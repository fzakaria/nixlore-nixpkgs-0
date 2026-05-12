From: "Elias-Graf" <Elias-Graf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: COSMIC - Handle polkit upgrade from 126 -> 127
Date: Tue, 12 May 2026 15:41:18 +0000
Message-ID: <508829.c4432244203@nixpkgs.nixlore.dev>
In-Reply-To: <508829@nixpkgs.nixlore.dev>
References: <508829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508829#issuecomment-4432244203
X-GitHub-Login: Elias-Graf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefossguy Let's continue the conversation about the NixOS tests here, as to not annoy the other subscribers of that thread.

I'm not too familiar with the iced toolkit. I would have to do some research to figure out if there are any sophisticated testing harnesses.

I've added several logs in my pull requests:

https://github.com/user-attachments/assets/14c11d92-4c41-4be8-814d-289b8426f532

If those are written to journalctl we could try to assert those. Although we may have to set `RUST_LOG` to something more verbose. And I'm not sure how env variables are propagated, since the binary is started by cosmic-session AFAIK. I can try to research this in the next few days if you wish.

I would also be willing to make a PR, just let me know :)

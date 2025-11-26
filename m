From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc
Date: Wed, 26 Nov 2025 20:10:38 +0000
Message-ID: <464967.c3583051198@nixpkgs.nixlore.dev>
In-Reply-To: <464967@nixpkgs.nixlore.dev>
References: <464967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464967#issuecomment-3583051198
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your system configuration does refer to an unsupported channel (and while I can imagine it's unrelated, you should fix that too).

AFAIK it's pretty irrelevant since my system config is based on flakes, so the channel isn't used at all. The reason it's even there is because that's when I originally installed NixOS.

As for the Rust failure, I have no clue what's causing it. I don't even know who maintains the package if I did, I'd add them to the issue, since they likely know better than I do how to fix this.

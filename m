From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Mon, 29 Dec 2025 10:19:08 +0000
Message-ID: <428206.c3696080626@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#issuecomment-3696080626
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timon-schelling Could you elaborate on:
> Might be a good idea to make X11 optional because we only support it as 'best effort' upstream.

Are you saying that even if this version works, the next might not?
What do you mean by making X11 optional?
How would that help?

I've built it with the extra libraries and now it seems to work well.
I do wonder why it wants access to the keyring!

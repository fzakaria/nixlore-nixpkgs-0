From: "encode42" <encode42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: modrinth-app: stuck compiling and build cache doesnt exist on hydra server
Date: Mon, 26 Oct 2026 15:04:36 +0000
Message-ID: <579149.c6419394048@nixpkgs.nixlore.dev>
In-Reply-To: <579149@nixpkgs.nixlore.dev>
References: <579149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579149#issuecomment-6419394048
X-GitHub-Login: encode42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I'm unable to reproduce this issue and am able to compile the app on my machine, part of my home manager config. What's the warning it got stuck on?

> modrinth-app is unfree because of their (imo stupid) branding policy.

I don't believe we have any sort of policy that disallows the distribution of Modrinth branding in binaries. As far as I can tell, all assets are licensed under GPL-3.0 alongside the code itself. From what I've gathered from other sources (such as the AUR package), this originates from the app using nonfree dependencies which transiently propagates.

This may be wrong, in either case I've asked the team to look into clarifying branding terms.

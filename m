From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_hardened: remove
Date: Fri, 01 May 2026 15:14:46 +0000
Message-ID: <502342.c4359985803@nixpkgs.nixlore.dev>
In-Reply-To: <502342@nixpkgs.nixlore.dev>
References: <502342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502342#issuecomment-4359985803
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case someone still wants to use linux-hardened, [NixOS Hardening](https://wiki.nixos.org/wiki/NixOS_Hardening#linux-hardened) page describes how to build it from source.

I think this is different from the linux_hardened in nixos-25.11.
This nixos wiki guide pull the whole kernel from the `anthraxx` github repo release, while in `nixos-25.11` it use the upstream kernel and just pull the patch from `anthraxx` github repo release.
The `nixos-25.11` approach is much safer to me.

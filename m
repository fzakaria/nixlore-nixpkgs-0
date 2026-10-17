From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: validate `extraApps` nextcloud version support
Date: Sat, 17 Oct 2026 11:08:53 +0000
Message-ID: <574937.c6233185193@nixpkgs.nixlore.dev>
In-Reply-To: <574937@nixpkgs.nixlore.dev>
References: <574937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574937#issuecomment-6233185193
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to the way we generate the apps lists, this should never happen. Did you encounter an issue with a specific app? If so, this should be fixed in nc4nix.

The use case is indeed apps that are not packaged in nixpkgs - I have one that I should arguably add to nixpkgs, and one that is hacky/special-purpose enough that it doesn't make sense for it to be in nixpkgs.

> my proposal would be to port this to Python

will have a look

From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomecast: fix version
Date: Wed, 26 Aug 2026 10:45:33 +0000
Message-ID: <555547.rc3861975654@nixpkgs.nixlore.dev>
In-Reply-To: <555547.rc3844957228@nixpkgs.nixlore.dev>
References: <555547@nixpkgs.nixlore.dev> <555547.rc3844957228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555547#discussion_r3861975654
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnomecast/package.nix b/pkgs/by-name/gn/gnomecast/package.nix
> @@ -12,7 +12,7 @@
>  with python3Packages;
>  buildPythonApplication {
>    pname = "gnomecast";
> -  version = "unstable-2022-04-23";
> +  version = "0-unstable-2022-04-23";

IMO PyPI releases should also be counted as a project version (The docs state "releases", not "git tag"), because the docs suggest using 0 only for these cases:

> no versions at all, or an incompatible versioning or tagging scheme

Also, the pinned rev itself says ` __version__ = '1.9.11'` (https://github.com/keredson/gnomecast/blob/d42d8915838b01c5cadacb322909e08ffa455d4f/gnomecast.py#L48)

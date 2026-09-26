From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jtdx: fix invalid unstable version scheme
Date: Sat, 26 Sep 2026 15:25:07 +0000
Message-ID: <565856.rc4111811907@nixpkgs.nixlore.dev>
In-Reply-To: <565856.rc4107104150@nixpkgs.nixlore.dev>
References: <565856@nixpkgs.nixlore.dev> <565856.rc4107104150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565856#discussion_r4111811907
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
> @@ -6,7 +6,7 @@
>  }:
>  wsjtx.overrideAttrs (old: {
>    pname = "jtdx";
> -  version = "unstable-2022-03-01";
> +  version = "159";
>    src = fetchgit {
>      url = "https://github.com/jtdx-project/jtdx.git";
>      rev = "2a0e2bea8c66c9ca94d2ea8034cf83a68cfa40eb";

This wouldn't work since the `old.version` comes from `wsjtx`, so i opted for `finalAttrs` arrangement instead.

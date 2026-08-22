From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogatto: fix invalid unstable version scheme
Date: Sat, 22 Aug 2026 14:58:06 +0000
Message-ID: <555346.rc3836301261@nixpkgs.nixlore.dev>
In-Reply-To: <555346.rc3836300213@nixpkgs.nixlore.dev>
References: <555346@nixpkgs.nixlore.dev> <555346.rc3836300213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555346#discussion_r3836301261
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frogatto/data.nix b/pkgs/by-name/fr/frogatto/data.nix
> @@ -6,7 +6,7 @@
>  
>  stdenv.mkDerivation {
>    pname = "frogatto-data";
> -  version = "unstable-2023-02-27";
> +  version = "0-unstable-2023-02-27";


There's 1.3.1 tag for this repo but not for the engine 👀
https://github.com/frogatto/frogatto/releases/tag/1.3.1

From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: 2026.03.29 -> 2026.05.02-osfree
Date: Sun, 03 May 2026 18:50:49 +0000
Message-ID: <515929.rc3178594838@nixpkgs.nixlore.dev>
In-Reply-To: <515929.patch.607d9a99b355@nixpkgs.nixlore.dev>
References: <515929@nixpkgs.nixlore.dev> <515929.patch.607d9a99b355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515929#discussion_r3178594838
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-x/package.nix b/pkgs/by-name/do/dosbox-x/package.nix
> @@ -27,13 +27,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dosbox-x";
> -  version = "2026.03.29";
> +  version = "2026.05.02-osfree";

I'm not sure whether this is what we want; here's [the portion of the `CHANGELOG` describing the difference between the two branches](https://github.com/joncampbell123/dosbox-x/blob/dosbox-x-v2026.05.02/CHANGELOG#L84-L90) as of version 2026.03.29:

> Code development now occurs across two primary branches: master for fully functional emulation, and main-osfree for versions of DOSBox-X where built-in MS-DOS OS emulation is disabled. The osfree branch can only boot a guest OS. main-osfree is for use in jurisdictions that enforce or wish to enforce OS level age verification, and therefore, may consider the MS-DOS emulation an OS that is subject to those laws. (joncampbell123).

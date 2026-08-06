From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 14:18:29 +0000
Message-ID: <471079.rc3729565826@nixpkgs.nixlore.dev>
In-Reply-To: <471079.rc3719161074@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.rc3719161074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r3729565826
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ark/wrapper.nix b/pkgs/by-name/ar/ark/wrapper.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  runCommand,
> +  R,
> +  ark,
> +  jq,
> +  makeWrapper,
> +  rPackages,
> +  recommendedPackages ? with rPackages; [

I tried to mimic existing wrapper of [R](https://github.com/NixOS/nixpkgs/blob/62fcafec2b30e911295150a2242c767f83d698d8/pkgs/development/r-modules/wrapper-radian.nix) and [Radian](https://github.com/NixOS/nixpkgs/blob/62fcafec2b30e911295150a2242c767f83d698d8/pkgs/development/r-modules/wrapper-radian.nix) which look like similar package.

Can you elaborate why it is not a good idea?

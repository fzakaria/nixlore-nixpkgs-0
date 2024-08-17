From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 17 Aug 2024 20:35:40 +0000
Message-ID: <331833.rc1720830517@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2244148073@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2244148073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1720830517
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-tedgemask/package.nix b/pkgs/by-name/va/vapoursynth-tedgemask/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  cmake,
> +  pkg-config,
> +  vapoursynth,
> +  ninja,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  name = "vapoursynth-tedgemask";

pname

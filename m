From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 02:59:45 +0000
Message-ID: <331833.rc2134362294@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.9033bd0f9396@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.9033bd0f9396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r2134362294
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth/package.nix b/pkgs/by-name/va/vapoursynth/package.nix
> @@ -17,13 +17,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "vapoursynth";
> -  version = "72";
> +  version = "71";

> [!NOTE]
> This change is done because the `vapoursynth` update broke `python3Packages.vapoursynth`
- see: https://github.com/NixOS/nixpkgs/pull/413321

I have no clue how to repair it unfortunately, but i guess this is probably a blocker for now

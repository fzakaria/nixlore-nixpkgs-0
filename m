From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 09:33:21 +0000
Message-ID: <331833.rc1869064328@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2477836392@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2477836392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1869064328
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-tcanny/package.nix b/pkgs/by-name/va/vapoursynth-tcanny/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    meson
> +    pkg-config
> +    ninja # resolves: Could not detect Ninja
> +  ];
> +
> +  meta = {
> +    description = "Filter for VapourSynth";

```suggestion
    description = "Canny edge detection for VapourSynth";
```

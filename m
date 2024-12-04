From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:56:54 +0000
Message-ID: <331833.rc1870201655@nixpkgs.nixlore.dev>
In-Reply-To: <331833.patch.f954c01843c5@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.patch.f954c01843c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870201655
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth-havsfunc/default.nix b/pkgs/development/python-modules/vapoursynth-havsfunc/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    vstools
> +  ];
> +
> +  pythonRelaxDeps = [ "vapoursynth" ];
> +
> +  meta = {
> +    description = "Holy's ported AviSynth functions for VapourSynth";
> +    homepage = "https://github.com/HomeOfVapourSynthEvolution/havsfunc";

```suggestion
    homepage = "https://github.com/HomeOfVapourSynthEvolution/havsfunc";
    changelog = "https://github.com/HomeOfVapourSynthEvolution/havsfunc/releases";
```

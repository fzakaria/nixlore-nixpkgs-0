From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 20:01:07 +0000
Message-ID: <331833.rc1870206922@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870206922
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vsmasktools/default.nix b/pkgs/development/python-modules/vsmasktools/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    vskernels
> +    vsexprtools
> +    vsrgtools
> +  ];
> +
> +  meta = {
> +    description = "Various masking tools for VapourSynth";
> +    homepage = "https://vsmasktools.encode.moe";

```suggestion
    homepage = "https://vsmasktools.encode.moe";
    changelog = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-masktools/releases";
```

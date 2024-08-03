From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sat, 03 Aug 2024 00:00:31 +0000
Message-ID: <331833.rc1702410688@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2216544826@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2216544826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1702410688
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vsdenoise/default.nix b/pkgs/development/python-modules/vsdenoise/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    vsrgtools
> +    vsmasktools
> +    vsaa
> +    vsscale
> +  ];
> +
> +  meta = {
> +    description = "VapourSynth denoising, regression, and motion-compensation functions";

```suggestion
    description = "VapourSynth denoising, regression, and motion-compensation functions";
    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-denoise";
```

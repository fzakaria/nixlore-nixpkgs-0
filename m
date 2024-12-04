From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:59:35 +0000
Message-ID: <331833.rc1870205261@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870205261
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vskernels/default.nix b/pkgs/development/python-modules/vskernels/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "vskernels.kernels"
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "Kernel objects for scaling and format conversion within VapourSynth";
> +    homepage = "https://vskernels.encode.moe/";

```suggestion
    homepage = "https://vskernels.encode.moe/";
    changelog = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-kernels/releases";
```

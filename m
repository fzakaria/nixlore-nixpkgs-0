From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 20:02:22 +0000
Message-ID: <331833.rc1870208340@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870208340
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vsrgtools/default.nix b/pkgs/development/python-modules/vsrgtools/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    "vsrgtools.aka_expr"
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "RgTools and related functions";
> +    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-rgtools";

```suggestion
    homepage = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-rgtools";
    changelog = "https://github.com/Jaded-Encoding-Thaumaturgy/vs-rgtools/releases";
```

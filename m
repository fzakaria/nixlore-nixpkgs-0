From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Wed, 04 Dec 2024 19:56:11 +0000
Message-ID: <331833.rc1870200830@nixpkgs.nixlore.dev>
In-Reply-To: <331833.r2479740738@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev> <331833.r2479740738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#discussion_r1870200830
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stgpytools/default.nix b/pkgs/development/python-modules/stgpytools/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "stgpytools.utils"
> +  ];
> +
> +  doCheck = false; # no tests
> +
> +  meta = {
> +    description = "Collection of stuff that's useful in general python programming";
> +    homepage = "https://github.com/Setsugennoao/stgpytools";

```suggestion
    homepage = "https://github.com/Setsugennoao/stgpytools";
    changelog = "https://github.com/Setsugennoao/stgpytools/releases";
```

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: use generic builder for toolchain
Date: Sun, 15 Nov 2026 21:59:35 +0000
Message-ID: <588386.rc4580422673@nixpkgs.nixlore.dev>
In-Reply-To: <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
References: <588386@nixpkgs.nixlore.dev> <588386.patch.09ad708dd31d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588386#discussion_r4580422673
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,205 @@
> [...]
> +  excludeDrvArgNames = [
> +    "buildGoModule"
> +    "extraPatches"
> +  ];
> +  extendDrvArgs =
> +    finalAttrs:
> +    {
> +      extraPatches ? [ ],

```suggestion
      patches ? [ ],
```

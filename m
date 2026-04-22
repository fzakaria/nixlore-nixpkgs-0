From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tofi-emoji: add tofi-emoji package
Date: Wed, 22 Apr 2026 18:35:52 +0000
Message-ID: <452873.rc3126138016@nixpkgs.nixlore.dev>
In-Reply-To: <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
References: <452873@nixpkgs.nixlore.dev> <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452873#discussion_r3126138016
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tofi-emoji/package.nix b/pkgs/by-name/to/tofi-emoji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  buildInputs = [
> +    tofi
> +    wl-clipboard
> +    wtype
> +    gawk
> +    coreutils
> +    gnused
> +  ];

```suggestion
```
We can get rid of it by using hardcoding paths in `postPatch` (done by `lib.getExe`)

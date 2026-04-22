From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tofi-emoji: add tofi-emoji package
Date: Wed, 22 Apr 2026 18:33:34 +0000
Message-ID: <452873.rc3126125452@nixpkgs.nixlore.dev>
In-Reply-To: <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
References: <452873@nixpkgs.nixlore.dev> <452873.patch.27d7fb782a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452873#discussion_r3126125452
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tofi-emoji/package.nix b/pkgs/by-name/to/tofi-emoji/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "noahpro99";
> +    repo = "tofi-emoji";
> +    rev = "275b8ca9dd67ac26683c9b498bf3528529735305";
> +    hash = "sha256-LhVeA5m5wTSMjH/w20hyITCkVxStSGgM6HqNmbmGrV8=";
> +  };

```suggestion
```
Can be moved out of `let ... in ...` and into `stdenv.mkDerivation` (and avoid `inherit`)
There's no reason to keep it here

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Tue, 21 Jul 2026 13:45:48 +0000
Message-ID: <544033.rc3622667486@nixpkgs.nixlore.dev>
In-Reply-To: <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev> <544033.patch.d1e64daf7486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#discussion_r3622667486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/cantor/default.nix b/pkgs/kde/gear/cantor/default.nix
> @@ -12,14 +12,55 @@
> [...]
> +    lua = false;
> +    python = false;
> +    R = false;
> +  },
> +
> +  texliveScheme ? texliveSmall,
> +  pythonEnv ? python3, # Replace with python3.withPackages
> +  rEnv ? R, # Replace with rPackages.rWrapper

```suggestion
```
I would just do that and add a comment that people should just overwrite R, python3 or textliveSmall itself to get more packages.

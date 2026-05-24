From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mistral-common: 1.8.8 -> 1.11.0
Date: Sun, 24 May 2026 14:13:29 +0000
Message-ID: <512667.rc3294783989@nixpkgs.nixlore.dev>
In-Reply-To: <512667.patch.0d16f3ccd602@nixpkgs.nixlore.dev>
References: <512667@nixpkgs.nixlore.dev> <512667.patch.0d16f3ccd602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512667#discussion_r3294783989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistral-common/default.nix b/pkgs/development/python-modules/mistral-common/default.nix
> @@ -5,118 +5,131 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DejbLY2i6Hp1J+spxMut5RKugj7rDyrZmp6v+5wqyWY=";
>    };
>  
> -  build-system = [ setuptools ];
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```

Definitely not required

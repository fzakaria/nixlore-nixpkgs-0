From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cwltool: 3.1.20250110105449 -> 3.1.20250925164626
Date: Wed, 22 Oct 2025 02:27:23 +0000
Message-ID: <448423.rc2450239008@nixpkgs.nixlore.dev>
In-Reply-To: <448423.patch.532616753d73@nixpkgs.nixlore.dev>
References: <448423@nixpkgs.nixlore.dev> <448423.patch.532616753d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448423#discussion_r2450239008
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwltool/package.nix b/pkgs/by-name/cw/cwltool/package.nix
> @@ -1,57 +1,39 @@
> [...]
>      tag = version;
> -    hash = "sha256-V0CQiNkIw81s6e9224qcfbsOqBvMo34q+lRURpRetKs=";
> +    hash = "sha256-esY/p7wm0HvLiX+jZENBye4NblYveYAXevYRQxk+u44=";
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
>        --replace-fail "prov == 1.5.1" "prov" \

It would be nice to use `pythonRelaxDeps` for this.

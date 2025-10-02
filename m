From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: add externalPath
Date: Thu, 02 Oct 2025 17:58:38 +0000
Message-ID: <447832.rc2399631927@nixpkgs.nixlore.dev>
In-Reply-To: <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
References: <447832@nixpkgs.nixlore.dev> <447832.patch.3106949fd710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447832#discussion_r2399631927
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -31,6 +31,11 @@ merging is handled.
>  :   A path that is contained in the Nix store. This can be a top-level store
>      path like `pkgs.hello` or a descendant like `"${pkgs.hello}/bin/hello"`.
>  
> +`types.externalPath`
> +
> +:   A path that is not contained in the Nix store. This can be a secret like

Absolute path?

"Typical use cases are: ..."

Would be a better formulation i think. We shouldnt be too opinonated with the docs.

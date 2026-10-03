From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Sat, 03 Oct 2026 15:57:43 +0000
Message-ID: <521771.rc4173829177@nixpkgs.nixlore.dev>
In-Reply-To: <521771.rc4173826070@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev> <521771.rc4173826070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#discussion_r4173829177
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d0/d0-blind-id/package.nix b/pkgs/by-name/d0/d0-blind-id/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    domain = "gitlab.com";
> +    owner = "xonotic";
> +    repo = "d0_blind_id";
> +    tag = "xonotic-v${finalAttrs.version}";
> +    hash = "sha256-ERiZZ32GMoLt0Fkp0yAhhW91tvXyjFlK3BlLaOl+HtM=";
> +  };
> +
> +  __structuredAttrs = true;

> > - Attribute `d0-blind-id` is a new package with `strictDeps` unset or set to `false`.
>        >   Please enable `strictDeps = true;` in pkgs/by-name/d0/d0-blind-id/package.nix.
>        >  (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)
>        > This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.

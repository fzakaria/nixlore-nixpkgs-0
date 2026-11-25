From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.antspyx: init at 0.6.3
Date: Wed, 25 Nov 2026 00:53:52 +0000
Message-ID: <573660.rc4688704598@nixpkgs.nixlore.dev>
In-Reply-To: <573660.patch.913037aa7c5e@nixpkgs.nixlore.dev>
References: <573660@nixpkgs.nixlore.dev> <573660.patch.913037aa7c5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573660#discussion_r4688704598
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antspyx/default.nix b/pkgs/development/python-modules/antspyx/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DH/yPd644aExLPTR6QttwkGsEZuWstGfYdEK2ablwAg=";
> +  };
> +
> +  # tries to clone and build its own ITK and ANTs, so unvendor
> +  # note (Oct. 13, 2026): the pinned ANTs version in configure_ANTS.sh is
> +  # currently slightly ahead of `ants.src`; specifically, unvendoring removes
> +  # new antspy support for transforming vector-valued images (resolved by next ants release).

```suggestion
  # The in configure_ANTS pinned ANT version is currently slightly ahead of `ants.src`.
  # Unvendoring removes support for transforming vector-valued images which will be resolved by the next release.
```

From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 20:03:22 +0000
Message-ID: <543239.rc3609099211@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609093841@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609093841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609099211
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  pkg-config,
> +  rustPlatform,
> +  texliveBasic,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  __structuredAttrs = true;
> +  strictDeps = true;

I was trying to preempt nixpkgs-vet, since it was complaining about `__structuredAttrs`, but I didn't realised `strictDeps` was already in place. Let me remove it.

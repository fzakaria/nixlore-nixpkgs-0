From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Fri, 15 May 2026 13:44:34 +0000
Message-ID: <516438.rc3248579825@nixpkgs.nixlore.dev>
In-Reply-To: <516438.rc3228855612@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.rc3228855612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3248579825
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  tantivy-go,
> +}:
> +buildGoModule (finalAttrs: {
> +  __structuredAttrs = true;

PS: A new default that should always be followed: https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-__structuredAttrs.

> All new top level packages must enable __structuredAttrs.

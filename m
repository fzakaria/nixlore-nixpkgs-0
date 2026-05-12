From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Tue, 12 May 2026 18:30:25 +0000
Message-ID: <516438.rc3228855612@nixpkgs.nixlore.dev>
In-Reply-To: <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3228855612
X-GitHub-Login: autrimpo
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

What is the purpose of this?

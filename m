From: "jschanck" <jschanck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlite: init at 1.0.45-unstable-2026-11-30
Date: Fri, 13 Nov 2026 19:13:28 +0000
Message-ID: <580602.rc4567532669@nixpkgs.nixlore.dev>
In-Reply-To: <580602.rc4566382937@nixpkgs.nixlore.dev>
References: <580602@nixpkgs.nixlore.dev> <580602.rc4566382937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580602#discussion_r4567532669
X-GitHub-Login: jschanck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-create-cascade/package.nix b/pkgs/by-name/ru/rust-create-cascade/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rust-create-cascade";
> +  version = "1.0.42";

~Do you need a `v1.0.44` for the Cargo.lock issue?~ I published https://github.com/mozilla/crlite/releases/tag/v1.0.44

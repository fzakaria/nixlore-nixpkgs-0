From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dedoc: init at 0.2.8
Date: Mon, 10 Nov 2025 22:55:09 +0000
Message-ID: <453352.rc2512244307@nixpkgs.nixlore.dev>
In-Reply-To: <453352.rc2512111845@nixpkgs.nixlore.dev>
References: <453352@nixpkgs.nixlore.dev> <453352.rc2512111845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453352#discussion_r2512244307
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dedoc/package.nix b/pkgs/by-name/de/dedoc/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "dedoc";
> +  version = "0.2.8";

This *is* version 0.2.8, as released by upstream. Upstream didn't tag it, but this version bump commit is the same commit as was in their crates.rs release 0.2.8. (This can be verified by running `curl -L https://crates.io/api/v1/crates/dedoc/0.2.8/download | tar xz && cat dedoc-0.2.8/.cargo_vcs_info.json`.)

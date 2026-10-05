From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 0-unstable-2026-09-09 -> 0-unstable-2026-10-04
Date: Mon, 05 Oct 2026 11:50:39 +0000
Message-ID: <570103.rc4183649341@nixpkgs.nixlore.dev>
In-Reply-To: <570103.patch.468e0125183c@nixpkgs.nixlore.dev>
References: <570103@nixpkgs.nixlore.dev> <570103.patch.468e0125183c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570103#discussion_r4183649341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-ad-hoc/package.nix b/pkgs/by-name/hy/hydra-ad-hoc/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    protobuf
> +    rust-jemalloc-sys
> +  ];
> +
> +  # The unit tests spin up a PostgreSQL instance, which is not available in the sandbox.

Can we use the postgresCheckHook?

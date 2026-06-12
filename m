From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noctalia: init at 4.7.7-unstable-2026-06-11
Date: Fri, 12 Jun 2026 19:13:04 +0000
Message-ID: <530804.rc3405681700@nixpkgs.nixlore.dev>
In-Reply-To: <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
References: <530804@nixpkgs.nixlore.dev> <530804.patch.16382d1eab98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530804#discussion_r3405681700
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  jemalloc,
> +  autoAddDriverRunpath,
> +  cudaSupport ? config.cudaSupport,
> +}:
> +
> +stdenv.mkDerivation {
> +  strictDeps = true;
> +  __structuredAttrs = true;

nit: This should just go below `pname` and `version`

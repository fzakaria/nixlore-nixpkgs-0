From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Tue, 22 Jul 2025 15:07:24 +0000
Message-ID: <427422.rc2222861212@nixpkgs.nixlore.dev>
In-Reply-To: <427422.rc2222392559@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.rc2222392559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2222861212
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  bash,
> +  musl,
> +  rust-jemalloc-sys,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "hayabusa-sec";
> +  version = "0-unstable-2025-07-17";

Well, that'd be a question for upstream who have already written 3.4.0-dev in the Cargo.toml

We could put 3.3.0 unstable too, but not just 0

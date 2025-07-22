From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: init at 3.3.0-unstable-2025-07-17
Date: Tue, 22 Jul 2025 15:49:32 +0000
Message-ID: <427422.rc2223020615@nixpkgs.nixlore.dev>
In-Reply-To: <427422.rc2222392559@nixpkgs.nixlore.dev>
References: <427422@nixpkgs.nixlore.dev> <427422.rc2222392559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427422#discussion_r2223020615
X-GitHub-Login: acid-bong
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

Welp, the convention is to use latest present release before the unstable commit, in which case it's 3.3.0

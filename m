From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkcs11-provider: enable entire test suite
Date: Tue, 11 Nov 2025 20:40:30 +0000
Message-ID: <460610.rc2515723412@nixpkgs.nixlore.dev>
In-Reply-To: <460610.patch.179b66ec2266@nixpkgs.nixlore.dev>
References: <460610@nixpkgs.nixlore.dev> <460610.patch.179b66ec2266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460610#discussion_r2515723412
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryoptic/package.nix b/pkgs/by-name/kr/kryoptic/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  clang,
> +  glibc,
> +  openssl,
> +  pkg-config,
> +  sqlite,
> +  fips ? false,

Include this even though it needs a custom OpenSSL build.

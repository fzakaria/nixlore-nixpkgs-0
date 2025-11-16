From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: enable risc-v
Date: Sun, 16 Nov 2025 21:27:07 +0000
Message-ID: <461813.rc2532252823@nixpkgs.nixlore.dev>
In-Reply-To: <461813.rc2531780579@nixpkgs.nixlore.dev>
References: <461813@nixpkgs.nixlore.dev> <461813.rc2531780579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461813#discussion_r2532252823
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -87,6 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "--disable-legacy-actions"
>      "--with-arm"
>      "--with-aarch64"
> +    "--with-riscv64"

Oh woops

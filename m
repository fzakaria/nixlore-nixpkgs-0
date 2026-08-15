From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisbpf: init at 0.10.0-unstable-2026-08-12
Date: Sat, 15 Aug 2026 06:44:19 +0000
Message-ID: <551808.rc3788759016@nixpkgs.nixlore.dev>
In-Reply-To: <551808.patch.72533fe80355@nixpkgs.nixlore.dev>
References: <551808@nixpkgs.nixlore.dev> <551808.patch.72533fe80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551808#discussion_r3788759016
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisbpf/package.nix b/pkgs/by-name/ae/aegisbpf/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  llvmPackages_18,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "aegisbpf";
> +  version = "0.10.0-unstable-2026-08-12";
> +
> +  src = fetchFromGitHub {

Is there a reason we're not using the latest stable release here?

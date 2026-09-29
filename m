From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: fix riscv64-linux build
Date: Tue, 29 Sep 2026 20:00:10 +0000
Message-ID: <562779.rc4137743504@nixpkgs.nixlore.dev>
In-Reply-To: <562779.rc4137723845@nixpkgs.nixlore.dev>
References: <562779@nixpkgs.nixlore.dev> <562779.rc4137723845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562779#discussion_r4137743504
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/ispc/package.nix b/pkgs/by-name/is/ispc/package.nix
> @@ -58,6 +60,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    inherit testedTargets;
>  
> +  # run_tests.py does not know riscv64 hosts and defaults to x86 targets
> +  patches = [

This PR already has rebuilds with the gate.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmod: 31 -> 34.2
Date: Wed, 04 Nov 2026 23:28:45 +0000
Message-ID: <525525.rc4474658242@nixpkgs.nixlore.dev>
In-Reply-To: <525525.patch.28bd649acfc6@nixpkgs.nixlore.dev>
References: <525525@nixpkgs.nixlore.dev> <525525.patch.28bd649acfc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525525#discussion_r4474658242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -53,69 +44,108 @@ stdenv.mkDerivation rec {
> [...]
> +    # ./testsuite/test-init
> +    # ./testsuite/test-initstate
> +    # ./testsuite/test-loaded
> +    # ./testsuite/test-modinfo
> +    # ./testsuite/test-modprobe
> +    # ./testsuite/test-new-module
> +    # ./testsuite/test-util
> +    # ./testsuite/test-weakdep

Please drop this

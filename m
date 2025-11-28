From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mklittlefs: init at 4.1.0
Date: Fri, 28 Nov 2025 10:26:20 +0000
Message-ID: <450086.rc2571178670@nixpkgs.nixlore.dev>
In-Reply-To: <450086.rc2571149959@nixpkgs.nixlore.dev>
References: <450086@nixpkgs.nixlore.dev> <450086.rc2571149959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450086#discussion_r2571178670
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mklittlefs/package.nix b/pkgs/by-name/mk/mklittlefs/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +      patchShebangs run_tests.sh
> +      patchShebangs tests/test_create
> +  '';
> +
> +  makeFlags = [
> +    "BUILD_CONFIG_NAME=-nixos"
> +    "CPPFLAGS=-DLFS_NAME_MAX=255 -Wno-error=vla-cxx-extension"

Hi,

Hum...
Probably better to set by env.
Im trying something.

Best Regards

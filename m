From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] depthai-core: init at 3.5.0
Date: Wed, 15 Apr 2026 17:46:18 +0000
Message-ID: <500215.rc3088360423@nixpkgs.nixlore.dev>
In-Reply-To: <500215.rc2938219718@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev> <500215.rc2938219718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215#discussion_r3088360423
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/depthai-core/package.nix b/pkgs/by-name/de/depthai-core/package.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +    # Depend on internet access
> +    (lib.cmakeBool "DEPTHAI_DYNAMIC_CALIBRATION_SUPPORT" false)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_REMOTE_CONNECTION" false)
> +
> +    # Do not have CMake file under /lib
> +    (lib.cmakeBool "DEPTHAI_ENABLE_CURL" false)
> +    (lib.cmakeBool "DEPTHAI_ENABLE_MP4V2" false)

Added to the PR description, going to resolve this to keep things clean.

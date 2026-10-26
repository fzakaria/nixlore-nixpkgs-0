From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang-package: init at 0.7.30
Date: Mon, 26 Oct 2026 14:40:24 +0000
Message-ID: <575767.rc4378558765@nixpkgs.nixlore.dev>
In-Reply-To: <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
References: <575767@nixpkgs.nixlore.dev> <575767.patch.3f84b30a69a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575767#discussion_r4378558765
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flang-package/package.nix b/pkgs/by-name/fl/flang-package/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +  # The archive has no top-level directory.
> +  sourceRoot = ".";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +  enableParallelBuilding = true;
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

Is this needed on Nixpkgs? Isn't it set by default?

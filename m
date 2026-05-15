From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geoarrow-rust: init at 0.6.1
Date: Fri, 15 May 2026 15:05:01 +0000
Message-ID: <519849.rc3249088866@nixpkgs.nixlore.dev>
In-Reply-To: <519849.rc3246919905@nixpkgs.nixlore.dev>
References: <519849@nixpkgs.nixlore.dev> <519849.rc3246919905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519849#discussion_r3249088866
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoarrow-rust/default.nix b/pkgs/development/python-modules/geoarrow-rust/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      __structuredAttrs = true;
> +
> +      nativeBuildInputs = with rustPlatform; [
> +        cargoSetupHook
> +        maturinBuildHook
> +      ];
> +
> +      postPatch = ''

Thanks I have added it.

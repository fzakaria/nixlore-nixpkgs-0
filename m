From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 15:44:44 +0000
Message-ID: <471049.rc2623816154@nixpkgs.nixlore.dev>
In-Reply-To: <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2623816154
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  dependencies = [ scikit-learn ];
> +
> +  # move tests from inside fastcan/ to a top-level tests/ directory
> +  postPatch = ''
> +    mkdir -p tests
> +    mv fastcan/narx/tests tests/narx
> +    mv fastcan/tests tests/
> +  '';

May be these can be removed right ? @GaetanLepage

From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.raspyrfm-client: init at 1.2.8
Date: Wed, 27 Aug 2025 03:22:06 +0000
Message-ID: <434618.rc2302739990@nixpkgs.nixlore.dev>
In-Reply-To: <434618.rc2283864141@nixpkgs.nixlore.dev>
References: <434618@nixpkgs.nixlore.dev> <434618.rc2283864141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434618#discussion_r2302739990
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raspyrfm-client/default.nix b/pkgs/development/python-modules/raspyrfm-client/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "raspyrfm_client" ];
> +
> +  nativeCheckInputs = [ rstr ];
> +
> +  # pytestCheckHook does not auto detect the only test, run manually

no, doesn't work either.

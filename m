From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.momongo: init at 0.1.5
Date: Tue, 30 Sep 2025 21:42:32 +0000
Message-ID: <447450.rc2392896828@nixpkgs.nixlore.dev>
In-Reply-To: <447450.rc2392838365@nixpkgs.nixlore.dev>
References: <447450@nixpkgs.nixlore.dev> <447450.rc2392838365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447450#discussion_r2392896828
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/momonga/default.nix b/pkgs/development/python-modules/momonga/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pyserial
> +  ];
> +

No, I disabled tests and specified why.

From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Thu, 10 Dec 2026 06:43:40 +0000
Message-ID: <599253.rc4868522401@nixpkgs.nixlore.dev>
In-Reply-To: <599253.rc4859107405@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.rc4859107405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4868522401
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix b/pkgs/development/python-modules/pyobjc-framework-LocalAuthentication/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  buildInputs = [ darwin.libffi ];
> +
> +  nativeBuildInputs = [
> +    darwin.DarwinTools # sw_vers
> +  ];

This package is darwin only.

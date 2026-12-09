From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keeper-commander: init at 18.1.12
Date: Wed, 09 Dec 2026 15:37:08 +0000
Message-ID: <599253.rc4859107405@nixpkgs.nixlore.dev>
In-Reply-To: <599253.patch.fd2049b79008@nixpkgs.nixlore.dev>
References: <599253@nixpkgs.nixlore.dev> <599253.patch.fd2049b79008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599253#discussion_r4859107405
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209153708.3dHMptSQNqAURPKXOQMi_azRVbWSXWh-5QsviJm3eJM@z>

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

At the source code `nativeBuildInputs` == `build-system`. Additionally, I think `DarwinTools` would better fit in `build-system`. Are they're always needed or only in darwin installations?

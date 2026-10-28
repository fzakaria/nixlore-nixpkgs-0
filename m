From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satochip-utils: init at 0.4.1
Date: Wed, 28 Oct 2026 17:23:00 +0000
Message-ID: <559720.rc4403840861@nixpkgs.nixlore.dev>
In-Reply-To: <559720.patch.0c81f4387d43@nixpkgs.nixlore.dev>
References: <559720@nixpkgs.nixlore.dev> <559720.patch.0c81f4387d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559720#discussion_r4403840861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptotools/default.nix b/pkgs/development/python-modules/pycryptotools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-6INyD24OVcIYDiWK9/bHAIh9crpeJBDLeUqQ9+P24HM=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeBuildInputs = [ pythonRelaxDepsHook ];
> +  pythonRelaxDeps = [ "requests" ]; # pycryptotools request requests~=2.32.3 which is older than the one in nixpkgs

We don't need a comment here

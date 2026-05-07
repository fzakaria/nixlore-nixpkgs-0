From: "Sulfiore" <Sulfiore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ovirt-engine-sdk: init at 4.6.3
Date: Thu, 07 May 2026 14:34:34 +0000
Message-ID: <511731.rc3202234207@nixpkgs.nixlore.dev>
In-Reply-To: <511731.rc3198223391@nixpkgs.nixlore.dev>
References: <511731@nixpkgs.nixlore.dev> <511731.rc3198223391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511731#discussion_r3202234207
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovirt-engine-sdk/default.nix b/pkgs/development/python-modules/ovirt-engine-sdk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-nPAkJ5K4kQy3st7MOIbbLM/XeVB+Rqwc4qUlcwdf098=";
> +  };
> +
> +  pyproject = true;
> +
> +  build-system = [ setuptools ];
> +
> +  buildInputs = [ libxml2 ];

I'm not sure to understand ? The postPatch replaces in the setup.py to the path of where the libxml2 would be at build time, or am I missing something ?

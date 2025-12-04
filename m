From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-country-flag: init at 2.1.0
Date: Thu, 04 Dec 2025 07:40:07 +0000
Message-ID: <467546.rc2587911205@nixpkgs.nixlore.dev>
In-Reply-To: <467546@nixpkgs.nixlore.dev>
References: <467546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467546#discussion_r2587911205
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emoji-country-flag/default.nix b/pkgs/development/python-modules/emoji-country-flag/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-Te3RJ+rHkr3q93C7hLE5xCZz91QC2IsFR0FluVEJOv4=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

```suggestion

doCheck = true;

nativeCheckInputs = [ pytestCheckHook ];

```

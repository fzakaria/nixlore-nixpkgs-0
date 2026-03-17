From: "Kharacternyk" <Kharacternyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 17 Mar 2026 20:40:10 +0000
Message-ID: <493089.rc2949450768@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2935945844@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2935945844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2949450768
X-GitHub-Login: Kharacternyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +
> +    src = fetchPypi {
> +      inherit (finalAttrs) pname version;
> +      hash = "sha256-cs93mNFlvAt24cEN0eowl8cGPELCHWZFI7ko6ItVSk8=";
> +    };
> +
> +    build-system = [ setuptools ];
> +  });

> I don't know if the package works well without the dependency.

I can't distinguish Modal with and without this library for my use cases, both CLI-wise and Python-API-wise, including typing/autocomplete. I'm fine with adding it standalone if @GaetanLepage prefers that. In that case I would need to list myself as the maintainer for it, right?

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Wed, 25 Mar 2026 08:03:05 +0000
Message-ID: <493089.rc2986473998@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2935945844@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2935945844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2986473998
X-GitHub-Login: GaetanLepage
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

> I'm fine with adding it standalone if @GaetanLepage prefers that. In that case I would need to list myself as the maintainer for it, right?

Yes, that's preferable.

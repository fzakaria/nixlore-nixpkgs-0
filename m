From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Tue, 17 Mar 2026 20:34:29 +0000
Message-ID: <493089.rc2949424751@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc2935945844@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc2935945844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2949424751
X-GitHub-Login: mana-byte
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

I don't know if the package works well without the dependency. Easy solution would be to just add type-certifi as a standalone and we are done.

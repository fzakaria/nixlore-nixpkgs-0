From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.minisbd: init at 0.9.3
Date: Tue, 17 Feb 2026 21:25:46 +0000
Message-ID: <491510.rc2819160642@nixpkgs.nixlore.dev>
In-Reply-To: <491510.patch.2572f96df44b@nixpkgs.nixlore.dev>
References: <491510@nixpkgs.nixlore.dev> <491510.patch.2572f96df44b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491510#discussion_r2819160642
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minisbd/default.nix b/pkgs/development/python-modules/minisbd/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LibreTranslate";
> +    repo = "MiniSBD";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-QAIuggOxoFeod4CaTDXDQj6UGwRpy4N1Pw0pTXHs7/A=";
> +  };
> +
> +  build-system = [ hatchling ];

https://github.com/LibreTranslate/MiniSBD/blob/a7d57ba980f5632f28fcd1b07cf262d9c80db8f9/pyproject.toml#L2-L3

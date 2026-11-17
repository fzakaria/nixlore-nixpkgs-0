From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioengiebelgium: init at 0.8.2
Date: Tue, 17 Nov 2026 13:29:50 +0000
Message-ID: <589306.rc4600238128@nixpkgs.nixlore.dev>
In-Reply-To: <589306.patch.1e1d72846fd5@nixpkgs.nixlore.dev>
References: <589306@nixpkgs.nixlore.dev> <589306.patch.1e1d72846fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589306#discussion_r4600238128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioengiebelgium/default.nix b/pkgs/development/python-modules/aioengiebelgium/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "DaanVervacke";
> +    repo = "aioengiebelgium";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-TfecqqRA+2nTMj+8wqSOMznHdFe0ZdVwTM3j557uHB8=";
> +  };
> +
> +  build-system = [ uv-build ];

Please patch out https://github.com/DaanVervacke/aioengiebelgium/blob/main/pyproject.toml#L2

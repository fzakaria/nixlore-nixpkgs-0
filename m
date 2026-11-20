From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioengiebelgium: init at 0.8.2
Date: Fri, 20 Nov 2026 21:51:00 +0000
Message-ID: <589306.rc4648122546@nixpkgs.nixlore.dev>
In-Reply-To: <589306.rc4600238128@nixpkgs.nixlore.dev>
References: <589306@nixpkgs.nixlore.dev> <589306.rc4600238128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589306#discussion_r4648122546
X-GitHub-Login: JamieMagee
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

I'd prefer to resolve the issue upstream https://github.com/DaanVervacke/aioengiebelgium/issues/32

From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.greencell-client: init at 1.0.3
Date: Thu, 16 Jul 2026 04:21:22 +0000
Message-ID: <540046.rc3592618639@nixpkgs.nixlore.dev>
In-Reply-To: <540046.rc3591253892@nixpkgs.nixlore.dev>
References: <540046@nixpkgs.nixlore.dev> <540046.rc3591253892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540046#discussion_r3592618639
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/greencell-client/default.nix b/pkgs/development/python-modules/greencell-client/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "csg-sa";
> +    repo = "greencell-client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-yj2vyAWv1wPsEUZEEc2fUfTLid6xfhZvHZebkIMA778=";
> +  };
> +
> +  env.SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;

Removed

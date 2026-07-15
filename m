From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.greencell-client: init at 1.0.3
Date: Wed, 15 Jul 2026 22:45:39 +0000
Message-ID: <540046.rc3591253892@nixpkgs.nixlore.dev>
In-Reply-To: <540046.patch.0941abff3ca6@nixpkgs.nixlore.dev>
References: <540046@nixpkgs.nixlore.dev> <540046.patch.0941abff3ca6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540046#discussion_r3591253892
X-GitHub-Login: mweinelt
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

That should be implicit with the setuptools-scm setup hook.

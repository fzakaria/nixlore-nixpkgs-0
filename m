From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sqlalchemy: 2.0.46 -> 2.0.47
Date: Mon, 20 Jul 2026 22:33:47 +0000
Message-ID: <494169.rc3617991101@nixpkgs.nixlore.dev>
In-Reply-To: <494169.rc3617963622@nixpkgs.nixlore.dev>
References: <494169@nixpkgs.nixlore.dev> <494169.rc3617963622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494169#discussion_r3617991101
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/1_3.nix b/pkgs/development/python-modules/sqlalchemy/1_3.nix
> @@ -0,0 +1,84 @@
> [...]
> +  version = "1.3.24";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "sqlalchemy";
> +    repo = "sqlalchemy";
> +    tag = "rel_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
> +    hash = "sha256-6qAjyqMVrugABHssAQuql3z1YHTAOSm5hARJuJXJJvo=";

I assume you copied the expression from sqlalchemy_1_4.

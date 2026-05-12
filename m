From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litellm: 1.83.7 -> 1.83.14
Date: Tue, 12 May 2026 22:55:46 +0000
Message-ID: <519539.rc3230351828@nixpkgs.nixlore.dev>
In-Reply-To: <519539.patch.025c5a333438@nixpkgs.nixlore.dev>
References: <519539@nixpkgs.nixlore.dev> <519539.patch.025c5a333438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519539#discussion_r3230351828
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
> @@ -115,12 +134,29 @@ buildPythonPackage rec {
>        # FIXME package redisvl
>        resend
>      ];
> +
> +    proxy-runtime = [

1.83.14 introduced a new optional dependency group that is needed at runtime https://github.com/BerriAI/litellm/blob/v1.83.14-stable/pyproject.toml#L90-L111

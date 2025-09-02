From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: pin virtualenv to 20.30.0
Date: Tue, 02 Sep 2025 16:40:02 +0000
Message-ID: <439521.rc2316630685@nixpkgs.nixlore.dev>
In-Reply-To: <439521.patch.7603691b5cc3@nixpkgs.nixlore.dev>
References: <439521@nixpkgs.nixlore.dev> <439521.patch.7603691b5cc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439521#discussion_r2316630685
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
> @@ -11,6 +11,17 @@ let
>      {
>        poetry = self.callPackage ./unwrapped.nix { };
> 
> +      # Poetry 2.1.4 officially requires virtualenv >=20.26.6, <20.33.0
> +      # otherwise will be incompatible with python312

It would be nice to link to https://github.com/python-poetry/poetry/issues/10490

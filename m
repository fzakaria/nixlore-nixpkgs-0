From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Use contemporary python packaging guidelines, adopt
Date: Sun, 20 Sep 2026 16:10:55 +0000
Message-ID: <556895.rc4057386033@nixpkgs.nixlore.dev>
In-Reply-To: <556895.rc3884283790@nixpkgs.nixlore.dev>
References: <556895@nixpkgs.nixlore.dev> <556895.rc3884283790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556895#discussion_r4057386033
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
> @@ -76,8 +78,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
>          - qmk lint
>        - ... and many more!
>      '';
> -    license = lib.licenses.mit;
> -    maintainers = [ ];
> +    license = lib.licenses.PLUS lib.licenses.gpl2;

The problem is that `lib.licenses.gpl2` makes the only/plus ambiguity representable, the existence of combinators does not change that

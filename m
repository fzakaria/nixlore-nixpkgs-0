From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: Use contemporary python packaging guidelines, adopt
Date: Fri, 28 Aug 2026 21:52:18 +0000
Message-ID: <556895.rc3884283790@nixpkgs.nixlore.dev>
In-Reply-To: <556895.patch.a3db8eb0cac4@nixpkgs.nixlore.dev>
References: <556895@nixpkgs.nixlore.dev> <556895.patch.a3db8eb0cac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556895#discussion_r3884283790
X-GitHub-Login: Sigmanificient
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

This does not strike any bell to me, and [i cannot find any usage of it](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22license+%3D+lib.licenses.PLUS%22&type=code)

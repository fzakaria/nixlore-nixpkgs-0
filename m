From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography: 45.0.4 -> 46.0.1; adopt
Date: Sun, 28 Sep 2025 13:24:45 +0000
Message-ID: <446515.rc2385813367@nixpkgs.nixlore.dev>
In-Reply-To: <446515.patch.0c6b081e66c1@nixpkgs.nixlore.dev>
References: <446515@nixpkgs.nixlore.dev> <446515.patch.0c6b081e66c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446515#discussion_r2385813367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -98,6 +98,9 @@ buildPythonPackage rec {
>        bsd3
>        psfl
>      ];
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [
> +      SuperSandro2000

Please remove me from here

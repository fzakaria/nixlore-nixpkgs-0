From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.bloodyad: 2.1.21 -> 2.5.0 (includes fixes to dependencies)
Date: Thu, 06 Nov 2025 22:29:18 +0000
Message-ID: <457902.rc2501062762@nixpkgs.nixlore.dev>
In-Reply-To: <457902.patch.6b8180b61235@nixpkgs.nixlore.dev>
References: <457902@nixpkgs.nixlore.dev> <457902.patch.6b8180b61235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457902#discussion_r2501062762
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kerbad/default.nix b/pkgs/development/python-modules/kerbad/default.nix
> @@ -44,7 +52,7 @@ buildPythonPackage rec {
>    meta = {
>      description = "Kerberos manipulation library in pure Python";
>      homepage = "https://github.com/CravateRouge/kerbad";
> -    changelog = "https://github.com/CravateRouge/kerbad/releases/tag/${src.tag}";
> +    # changelog = "https://github.com/CravateRouge/kerbad/releases/tag/${src.tag}";

Git commit is flawed. This appears to be simply commented in this commit.

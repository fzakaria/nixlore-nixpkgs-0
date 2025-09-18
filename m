From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptoparser: clean up package from unwanted files
Date: Thu, 18 Sep 2025 07:15:39 +0000
Message-ID: <443724.rc2357791769@nixpkgs.nixlore.dev>
In-Reply-To: <443724.rc2355387925@nixpkgs.nixlore.dev>
References: <443724@nixpkgs.nixlore.dev> <443724.rc2355387925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443724#discussion_r2357791769
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
> @@ -24,6 +25,14 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # https://gitlab.com/coroner/cryptoparser/-/merge_requests/2
> +    (fetchpatch {
> +      url = "https://gitlab.com/coroner/cryptoparser/-/commit/512b5d6e30784594db46bcd0071d63da7065e478.patch";
> +      hash = "sha256-6NE7b1FRLfZNDysLUY2IC9FLNROW6j/cpubE0ix+h9c=";
> +    })

Good point. Done.

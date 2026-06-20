From: "levyguillaume" <levyguillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.joserfc: 1.6.1 -> 1.6.9
Date: Sat, 20 Jun 2026 17:08:54 +0000
Message-ID: <517993.rc3447074705@nixpkgs.nixlore.dev>
In-Reply-To: <517993.rc3445211990@nixpkgs.nixlore.dev>
References: <517993@nixpkgs.nixlore.dev> <517993.rc3445211990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517993#discussion_r3447074705
X-GitHub-Login: levyguillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joserfc/default.nix b/pkgs/development/python-modules/joserfc/default.nix
> @@ -16,14 +16,14 @@
>  
>  buildPythonPackage rec {
>    pname = "joserfc";
> -  version = "1.6.1";
> +  version = "1.6.5";

Hello, thanks for the input. I have updated the version number as per your request and corrected the hash. Out of curiosity, was there a reason for not upgrading to 1.7.x ? Breaking changes, maybe ?

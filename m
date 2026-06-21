From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.joserfc: 1.6.1 -> 1.6.9
Date: Sun, 21 Jun 2026 02:04:04 +0000
Message-ID: <517993.rc3447786038@nixpkgs.nixlore.dev>
In-Reply-To: <517993.rc3445211990@nixpkgs.nixlore.dev>
References: <517993@nixpkgs.nixlore.dev> <517993.rc3445211990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517993#discussion_r3447786038
X-GitHub-Login: dotlambda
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

Yes, that's less likely to be backportable. Feel free to open a PR for 1.7 once this PR is merged.

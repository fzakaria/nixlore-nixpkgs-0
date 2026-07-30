From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mwclient: 0.11.0 -> 0.11.0-unstable-2026-04-08 (and adopt)
Date: Thu, 30 Jul 2026 22:21:24 +0000
Message-ID: <542741.rc3686644331@nixpkgs.nixlore.dev>
In-Reply-To: <542741.rc3674684601@nixpkgs.nixlore.dev>
References: <542741@nixpkgs.nixlore.dev> <542741.rc3674684601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542741#discussion_r3686644331
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwclient/default.nix b/pkgs/development/python-modules/mwclient/default.nix
> @@ -9,24 +9,26 @@
> [...]
> +    sha256 = "sha256-R2erz4oo6111haxlc9zhpgWhihFjMT2Mg/kdWERzcp4=";
>    };
>  
>    propagatedBuildInputs = [
>      requests
>      requests-oauthlib
>      six
> +    hatchling

would have been nicer to put this above dependencies

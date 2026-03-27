From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manifestoo-core: add changelog location
Date: Fri, 27 Mar 2026 11:31:05 +0000
Message-ID: <503976.rc3000472816@nixpkgs.nixlore.dev>
In-Reply-To: <503976.rc2999961197@nixpkgs.nixlore.dev>
References: <503976@nixpkgs.nixlore.dev> <503976.rc2999961197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503976#discussion_r3000472816
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manifestoo-core/default.nix b/pkgs/development/python-modules/manifestoo-core/default.nix
> @@ -22,6 +22,7 @@ buildPythonPackage rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> +    changelog = "https://github.com/acsone/manifestoo-core/blob/main/HISTORY.rst";

Yes, that'd be even better.

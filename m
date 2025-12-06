From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.debugpy: make src reproducible
Date: Sat, 06 Dec 2025 05:54:08 +0000
Message-ID: <468328.rc2594585936@nixpkgs.nixlore.dev>
In-Reply-To: <468328.patch.a2457971717b@nixpkgs.nixlore.dev>
References: <468328@nixpkgs.nixlore.dev> <468328.patch.a2457971717b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468328#discussion_r2594585936
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -46,11 +46,6 @@ buildPythonPackage rec {
>    };
>  
>    patches = [
> -    # Use nixpkgs version instead of versioneer
> -    (replaceVars ./hardcode-version.patch {

No longer necessary since https://github.com/microsoft/debugpy/pull/866

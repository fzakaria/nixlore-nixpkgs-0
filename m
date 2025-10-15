From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 15 Oct 2025 02:32:53 +0000
Message-ID: <452102.rc2430952636@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc2430850941@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc2430850941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2430952636
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txtai/default.nix b/pkgs/development/python-modules/txtai/default.nix
> @@ -290,7 +290,7 @@ buildPythonPackage {
>    ++ optional-dependencies.api
>    ++ optional-dependencies.similarity;
>  
> -  pytestFlagsArray = [
> +  enabledTestPaths = [
>      "test/python/*"

@happysalada Did you really mean to exclude subdirectories?

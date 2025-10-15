From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 15 Oct 2025 02:17:05 +0000
Message-ID: <452102.rc2430935687@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc2430850941@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc2430850941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2430935687
X-GitHub-Login: ShamrockLee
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

IIRC, `test/python/` roughly means `test/python/**/test_*.py` or `test/python/**/*_test.py`, which is different from `test/python/*`.

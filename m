From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: transition from pytestFlagsArray (2nd round)
Date: Wed, 10 Dec 2025 10:12:16 +0000
Message-ID: <452102.rc2606017596@nixpkgs.nixlore.dev>
In-Reply-To: <452102.rc2430850941@nixpkgs.nixlore.dev>
References: <452102@nixpkgs.nixlore.dev> <452102.rc2430850941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452102#discussion_r2606017596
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

> I included the `--override-ini` change mentioned above.

Change dropped.

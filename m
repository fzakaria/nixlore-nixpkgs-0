From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.pdm-backend: move hg tests to mercurial.passthru.tests
Date: Tue, 08 Dec 2026 18:33:34 +0000
Message-ID: <598106.rc4845721741@nixpkgs.nixlore.dev>
In-Reply-To: <598106.patch.450a921c5109@nixpkgs.nixlore.dev>
References: <598106@nixpkgs.nixlore.dev> <598106.patch.450a921c5109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598106#discussion_r4845721741
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
> @@ -30,7 +29,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      editables
>      gitMinimal
> -    mercurial
> +    #mercurial  # tested through mercurial.passthru.tests.pdm-backend instead

Do we need this line?
```suggestion
```

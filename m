From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth: 2.57.0 -> 2.63.1
Date: Mon, 16 Nov 2026 18:18:21 +0000
Message-ID: <584613.rc4589675619@nixpkgs.nixlore.dev>
In-Reply-To: <584613.patch.c642e04ecfcb@nixpkgs.nixlore.dev>
References: <584613@nixpkgs.nixlore.dev> <584613.patch.c642e04ecfcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584613#discussion_r4589675619
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -87,9 +87,6 @@ buildPythonPackage rec {
>  
>    disabledTestPaths = [
>      "system_tests/"
> -
> -    # cryptography 44 compat issue
> -    "tests/transport/test__mtls_helper.py::TestDecryptPrivateKey::test_success"

Why are you removing this? It should be documented in the PR description.

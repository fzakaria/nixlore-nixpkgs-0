From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 3.14.1 -> 3.51.0
Date: Wed, 25 Nov 2026 19:49:47 +0000
Message-ID: <589169.rc4700065070@nixpkgs.nixlore.dev>
In-Reply-To: <589169.patch.0b82df9edd78@nixpkgs.nixlore.dev>
References: <589169@nixpkgs.nixlore.dev> <589169.patch.0b82df9edd78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589169#discussion_r4700065070
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -120,6 +124,21 @@ buildPythonPackage (finalAttrs: {
>  
>      # flaky
>      "tests/lib/test_azure_redirects.py::test_sync_redirect_origin"
> +
> +    # FileNotFoundError: [Errno 2] No such file or directory: 'git'

Can't we add `gitMinimal`?

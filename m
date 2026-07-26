From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patchright: disable python metadata check
Date: Sun, 26 Jul 2026 11:07:33 +0000
Message-ID: <545878.rc3652342506@nixpkgs.nixlore.dev>
In-Reply-To: <545878.patch.5bde6e23262d@nixpkgs.nixlore.dev>
References: <545878@nixpkgs.nixlore.dev> <545878.patch.5bde6e23262d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545878#discussion_r3652342506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
> @@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
>    # Module has no tests
>    doCheck = false;
>  
> +  dontCheckPythonMetadata = true;

Please add a one sentence comment

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Sat, 20 Jun 2026 00:44:58 +0000
Message-ID: <507572.rc3445084132@nixpkgs.nixlore.dev>
In-Reply-To: <507572.patch.586c2d76acc2@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev> <507572.patch.586c2d76acc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#discussion_r3445084132
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
> @@ -53,32 +55,33 @@ buildPythonPackage (finalAttrs: {
> [...]
>    ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
>  
>    pythonImportsCheck = [ "lxml-stubs" ];
>  
> +  pytestFlags = [
> +    "--revealtype-disable-adapter=basedpyright"
> +    "--revealtype-disable-adapter=pyrefly"
> +    "--revealtype-disable-adapter=ty"

Can you add a comment explaining what these do?

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop abbradar
Date: Thu, 21 Aug 2025 10:01:34 +0000
Message-ID: <429059.rc2290549944@nixpkgs.nixlore.dev>
In-Reply-To: <429059.patch.978931902c68@nixpkgs.nixlore.dev>
References: <429059@nixpkgs.nixlore.dev> <429059.patch.978931902c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429059#discussion_r2290549944
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -227,7 +227,7 @@ buildPythonPackage rec {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [
> -      abbradar
> +      jyp

Rebase went wrong here - this fails Eval, too.

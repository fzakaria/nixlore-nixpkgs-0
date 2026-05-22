From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.github-webhook: modernize and migrate to pyproject
Date: Fri, 22 May 2026 13:15:51 +0000
Message-ID: <522860.rc3288614689@nixpkgs.nixlore.dev>
In-Reply-To: <522860.patch.deae2ad487d6@nixpkgs.nixlore.dev>
References: <522860@nixpkgs.nixlore.dev> <522860.patch.deae2ad487d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522860#discussion_r3288614689
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/github-webhook/default.nix b/pkgs/development/python-modules/github-webhook/default.nix
> @@ -4,19 +4,21 @@
> [...]
> +  setuptools,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "github-webhook";
>    version = "1.0.4";
>    format = "setuptools";

Need moving to `pyproject = true`

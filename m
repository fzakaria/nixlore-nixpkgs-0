From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.github-webhook: modernize and migrate to pyproject
Date: Fri, 22 May 2026 15:01:32 +0000
Message-ID: <522860.rc3289281610@nixpkgs.nixlore.dev>
In-Reply-To: <522860.rc3288614689@nixpkgs.nixlore.dev>
References: <522860@nixpkgs.nixlore.dev> <522860.rc3288614689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522860#discussion_r3289281610
X-GitHub-Login: SandaruKasa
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

Yeah, sorry, missed it.

Fixed now, `nix store make-content-addressed` show no changes to the output before and after this PR

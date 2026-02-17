From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.argostranslate: modernize, update, and enable tests
Date: Tue, 17 Feb 2026 21:14:37 +0000
Message-ID: <491472.rc2819117777@nixpkgs.nixlore.dev>
In-Reply-To: <491472.rc2819005321@nixpkgs.nixlore.dev>
References: <491472@nixpkgs.nixlore.dev> <491472.rc2819005321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491472#discussion_r2819117777
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argostranslate/default.nix b/pkgs/development/python-modules/argostranslate/default.nix
> @@ -59,7 +64,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Open-source offline translation library written in Python";
>      homepage = "https://www.argosopentech.com";
> +    changelog = "${finalAttrs.src.meta.homepage}/releases/tag/${finalAttrs.src.tag}";

I figured this would make it easier to switch upstream repos, but I'm happy to revert it.

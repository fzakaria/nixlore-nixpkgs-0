From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Mon, 30 Mar 2026 03:09:47 +0000
Message-ID: <504804.rc3007295072@nixpkgs.nixlore.dev>
In-Reply-To: <504804.patch.dcca81dcf5db@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.patch.dcca81dcf5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3007295072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  fetchFromGitHub,
> +  fetchPypi,
> +  japaneseSupport ? true,
> +  mecab,
> +}:
> +let
> +  version = "3.10.1";
> +  python = python3.override {

Use `python3Packages.overrideScope`

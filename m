From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chromadb: disable flaky tests
Date: Mon, 28 Jul 2025 06:56:19 +0000
Message-ID: <427892.rc2234947473@nixpkgs.nixlore.dev>
In-Reply-To: <427892.patch.0a9bcf77251c@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev> <427892.patch.0a9bcf77251c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892#discussion_r2234947473
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -167,6 +168,7 @@ buildPythonPackage rec {
>      pytestCheckHook
>      sqlite
>      starlette
> +    writableTmpDirAsHomeHook

Why is this needed if you're removing some tests ?

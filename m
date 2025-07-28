From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chromadb: disable flaky tests
Date: Mon, 28 Jul 2025 15:37:45 +0000
Message-ID: <427892.rc2236996574@nixpkgs.nixlore.dev>
In-Reply-To: <427892.rc2234947473@nixpkgs.nixlore.dev>
References: <427892@nixpkgs.nixlore.dev> <427892.rc2234947473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427892#discussion_r2236996574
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

Fair enough then, let's leave it there

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Tue, 24 Mar 2026 22:42:31 +0000
Message-ID: <502893.rc2984740650@nixpkgs.nixlore.dev>
In-Reply-To: <502893.rc2984702715@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev> <502893.rc2984702715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#discussion_r2984740650
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kopf/default.nix b/pkgs/development/python-modules/kopf/default.nix
> @@ -44,6 +47,7 @@ buildPythonPackage rec {
>      python-json-logger
>      aiohttp
>      iso8601
> +    jsonpatch
>      clickclick

This was from the before this PR :eyes: let me fix it tho

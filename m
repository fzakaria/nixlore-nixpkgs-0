From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kopf: fix build
Date: Tue, 24 Mar 2026 22:35:35 +0000
Message-ID: <502893.rc2984704242@nixpkgs.nixlore.dev>
In-Reply-To: <502893.patch.c85c6a577602@nixpkgs.nixlore.dev>
References: <502893@nixpkgs.nixlore.dev> <502893.patch.c85c6a577602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502893#discussion_r2984704242
X-GitHub-Login: NickCao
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
>      typing-extensions

No longer needed.

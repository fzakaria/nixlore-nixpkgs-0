From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] szurubooru: 2.5-unstable-2025-07-19 -> 2.5-unstable-2026-07-25
Date: Thu, 30 Jul 2026 00:37:48 +0000
Message-ID: <532402.rc3679020194@nixpkgs.nixlore.dev>
In-Reply-To: <532402.patch.a0a29c9ac6af@nixpkgs.nixlore.dev>
References: <532402@nixpkgs.nixlore.dev> <532402.patch.a0a29c9ac6af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532402#discussion_r3679020194
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/szurubooru/server.nix b/pkgs/servers/web-apps/szurubooru/server.nix
> @@ -3,48 +3,20 @@
> [...]
> -  python = python3.override {
> -    self = python;
> -    packageOverrides = lib.composeManyExtensions overrides;
> -  };
> -in
> -
> -python.pkgs.buildPythonApplication {
> +python3.pkgs.buildPythonApplication {

```suggestion
python3Packages.buildPythonApplication {
```
is preferred

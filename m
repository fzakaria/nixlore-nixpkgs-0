From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 15 Feb 2026 06:49:02 +0000
Message-ID: <480523.rc2808656930@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2808656930
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +let
> +  version = "1.21.0";
> +
> +  binaries = {

Instead of fetching those binaries you can build them

https://github.com/tw93/Mole/blob/88a4c83a2b5d13bc885520d0e950cf614a24a923/Makefile#L28-L36

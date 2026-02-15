From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mole-cleaner: init at 1.21.0
Date: Sun, 15 Feb 2026 06:49:29 +0000
Message-ID: <480523.rc2808657341@nixpkgs.nixlore.dev>
In-Reply-To: <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
References: <480523@nixpkgs.nixlore.dev> <480523.patch.2783179290cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480523#discussion_r2808657341
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  gawk,
> +  gdu,
> +  versionCheckHook,
> +  writableTmpDirAsHomeHook,
> +}:
> +
> +let
> +  version = "1.21.0";

1.26.0 is out

https://github.com/tw93/Mole/releases/tag/V1.26.0

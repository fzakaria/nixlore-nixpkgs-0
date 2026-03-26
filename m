From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.1.1
Date: Thu, 26 Mar 2026 08:27:42 +0000
Message-ID: <503571.rc2993228391@nixpkgs.nixlore.dev>
In-Reply-To: <503571.patch.9945849bf1af@nixpkgs.nixlore.dev>
References: <503571@nixpkgs.nixlore.dev> <503571.patch.9945849bf1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503571#discussion_r2993228391
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -21,7 +21,7 @@
>  
>  buildPythonPackage (finalAttrs: {
>    pname = "devpi-ldap";
> -  version = "2.1.1-unstable-2026-01-22";
> +  version = "2.1.1";

1. this is a downgrade
2. the version is changed without hash-change

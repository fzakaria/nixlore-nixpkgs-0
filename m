From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-ldap: 2.1.1-unstable-2023-11-28 -> 2.1.1
Date: Sun, 31 Aug 2025 15:28:42 +0000
Message-ID: <438897.rc2312514675@nixpkgs.nixlore.dev>
In-Reply-To: <438897.patch.842360225bc7@nixpkgs.nixlore.dev>
References: <438897@nixpkgs.nixlore.dev> <438897.patch.842360225bc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438897#discussion_r2312514675
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
> @@ -16,7 +16,7 @@
>  
>  buildPythonPackage rec {
>    pname = "devpi-ldap";
> -  version = "2.1.1-unstable-2023-11-28";
> +  version = "2.1.1";

I don't understand. This only changes the apparent version, and the rev pinned in l. 27 is intentionally more recent than the 2.1.1. tag. The apparent version should keep reflecting that, no?

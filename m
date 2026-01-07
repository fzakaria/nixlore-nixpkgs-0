From: "jugendhacker" <jugendhacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdroidserver: 2.4.3 -> 2.4.3-unstable-2026-01-05
Date: Wed, 07 Jan 2026 21:59:00 +0000
Message-ID: <477514.rc2670203689@nixpkgs.nixlore.dev>
In-Reply-To: <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
References: <477514@nixpkgs.nixlore.dev> <477514.patch.d7dd6f410829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477514#discussion_r2670203689
X-GitHub-Login: jugendhacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fd/fdroidserver/package.nix b/pkgs/by-name/fd/fdroidserver/package.nix
> @@ -54,48 +47,49 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  dependencies = with python3Packages; [
> -    androguard
> -    biplist
> -    clint
> -    defusedxml
> -    gitpython
> -    libcloud
> -    libvirt

Libvirt was intentionally added in #351951 should we really remove it? What's your opinion @Golbinex ?

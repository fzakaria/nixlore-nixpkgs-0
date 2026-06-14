From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chkcrontab: migrate to pyproject
Date: Sun, 14 Jun 2026 14:33:00 +0000
Message-ID: <519580.rc3409694097@nixpkgs.nixlore.dev>
In-Reply-To: <519580.patch.b6595a154173@nixpkgs.nixlore.dev>
References: <519580@nixpkgs.nixlore.dev> <519580.patch.b6595a154173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519580#discussion_r3409694097
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chkcrontab/package.nix b/pkgs/by-name/ch/chkcrontab/package.nix
> @@ -4,18 +4,24 @@
>    fetchPypi,
>  }:
>  
> -with python3.pkgs;
> -
> -buildPythonApplication (finalAttrs: {
> +python3.pkgs.buildPythonApplication (finalAttrs: {

Prefer pyhon3Packages instead cause it splices properly, see #525259

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman: 3.19.1 -> 3.20.1; barman: fix build failure on darwin
Date: Sat, 03 Oct 2026 16:47:01 +0000
Message-ID: <564426.rc4173983135@nixpkgs.nixlore.dev>
In-Reply-To: <564426.patch.e9f940440aae@nixpkgs.nixlore.dev>
References: <564426@nixpkgs.nixlore.dev> <564426.patch.e9f940440aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564426#discussion_r4173983135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
> @@ -82,11 +80,53 @@ python3Packages.buildPythonApplication (finalAttrs: {
>  
>    meta = {
>      description = "Backup and Recovery Manager for PostgreSQL";
> -    homepage = "https://www.pgbarman.org/";
> +    longDescription = ''

That is way to long

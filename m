From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reposilitePlugins.*: add pname
Date: Tue, 03 Feb 2026 22:10:07 +0000
Message-ID: <486696.rc2761208664@nixpkgs.nixlore.dev>
In-Reply-To: <486696.rc2761182856@nixpkgs.nixlore.dev>
References: <486696@nixpkgs.nixlore.dev> <486696.rc2761182856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486696#discussion_r2761208664
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reposilite/plugins.nix b/pkgs/by-name/re/reposilite/plugins.nix
> @@ -18,9 +18,13 @@ makeScopeWithSplicing' {
> [...]
> -          { name, hash }:
> +          {
> +            name,
> +            hash,
> +          }:
>            let
>              inherit (reposilite) version;
> +            pname = name;

> Given the issue you linked mentioned repology and whatnot, I am led to believe this would make pname a nondescript plugin name

Repology adds a prefix depending on what package sets packages are in for nixpkgs.

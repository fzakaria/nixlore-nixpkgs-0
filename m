From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pdfding: init
Date: Mon, 09 Feb 2026 20:06:05 +0000
Message-ID: <481927.rc2784277794@nixpkgs.nixlore.dev>
In-Reply-To: <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
References: <481927@nixpkgs.nixlore.dev> <481927.patch.c2c711dd7ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481927#discussion_r2784277794
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfding/package.nix b/pkgs/by-name/pd/pdfding/package.nix
> @@ -0,0 +1,205 @@
> +{
> +  lib,
> +  python3,
> +  callPackage,
> +  fetchFromGitHub,
> +  fetchpatch2,
> +  makeWrapper,
> +  nixosTests,

```suggestion
  lib,
  callPackage,
  fetchFromGitHub,
  fetchpatch2,
  makeWrapper,
  nixosTests,
  
  python3,
```

From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] birdfont: migrate to by-name, fix gcc15 error
Date: Mon, 02 Mar 2026 14:54:18 +0000
Message-ID: <494410.rc2872894302@nixpkgs.nixlore.dev>
In-Reply-To: <494410.patch.d3520614a764@nixpkgs.nixlore.dev>
References: <494410@nixpkgs.nixlore.dev> <494410.patch.d3520614a764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494410#discussion_r2872894302
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/birdfont/package.nix b/pkgs/by-name/bi/birdfont/package.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "birdfont";
> -  version = "2.33.6";
> +  version = "2.33.6-unstable-2025-11-23";

```suggestion
  version = "2.33.6-unstable-2025-11-23"; # For gcc15 error fix, remove unstable versioning in next release
```

From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] consumo: init at 0.13.0
Date: Mon, 23 Mar 2026 07:13:00 +0000
Message-ID: <501618.rc2973266940@nixpkgs.nixlore.dev>
In-Reply-To: <501618.patch.bae385375472@nixpkgs.nixlore.dev>
References: <501618@nixpkgs.nixlore.dev> <501618.patch.bae385375472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501618#discussion_r2973266940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/consumo/package.nix b/pkgs/by-name/co/consumo/package.nix
> @@ -0,0 +1,61 @@
> +{
> +  fetchFromGitHub,
> +  lib,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```

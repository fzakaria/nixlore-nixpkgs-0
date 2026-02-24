From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvibrant: init at 1.1.0
Date: Tue, 24 Feb 2026 02:36:30 +0000
Message-ID: <492430.rc2844153444@nixpkgs.nixlore.dev>
In-Reply-To: <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
References: <492430@nixpkgs.nixlore.dev> <492430.patch.05fda05ad3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492430#discussion_r2844153444
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
> @@ -0,0 +1,43 @@
> +{
> +  fetchFromGitHub,
> +  pkgs,
> +  stdenv,
> +}:

We don't use `pkgs` here.
Also, Python is not required.

```suggestion
{ 
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
}:
```

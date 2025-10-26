From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Sun, 26 Oct 2025 01:26:26 +0000
Message-ID: <455683.rc2463150800@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r2463150800
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/assets.nix b/pkgs/by-name/cu/cubyz/assets.nix
> @@ -0,0 +1,25 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchgit,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "fc6e9a79b7806fe753799ac0ebe83735da9cd999";

```suggestion
  version = "0-unstable-2025-09-13";
```

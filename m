From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] added-astm
Date: Sun, 16 Nov 2025 05:42:30 +0000
Message-ID: <462139.rc2531369263@nixpkgs.nixlore.dev>
In-Reply-To: <462139.patch.0c2e193fc31c@nixpkgs.nixlore.dev>
References: <462139@nixpkgs.nixlore.dev> <462139.patch.0c2e193fc31c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462139#discussion_r2531369263
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
> @@ -0,0 +1,43 @@
> +{ stdenv
> +, gcc
> +, lib
> +, nlohmann_json
> +, fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Use finalAttrs pattern

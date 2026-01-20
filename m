From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] groff: 1.23.0 -> 1.24.1
Date: Tue, 20 Jan 2026 16:17:39 +0000
Message-ID: <481765.rc2709081982@nixpkgs.nixlore.dev>
In-Reply-To: <481765.patch.efb792de48f1@nixpkgs.nixlore.dev>
References: <481765@nixpkgs.nixlore.dev> <481765.patch.efb792de48f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481765#discussion_r2709081982
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
> @@ -24,22 +25,25 @@
> [...]
>  }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  urw-fonts = fetchFromGitHub {
> +    owner = "ArtifexSoftware";
> +    repo = "urw-base35-fonts";
> +    rev = "20200910";

```suggestion
    tag = "20200910";
```

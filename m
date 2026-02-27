From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgres-language-server: 0.20.0 -> 0.21.0
Date: Fri, 27 Feb 2026 21:12:04 +0000
Message-ID: <492585.rc2866227003@nixpkgs.nixlore.dev>
In-Reply-To: <492585.patch.1c2391493a91@nixpkgs.nixlore.dev>
References: <492585@nixpkgs.nixlore.dev> <492585.patch.1c2391493a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492585#discussion_r2866227003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-language-server/package.nix b/pkgs/by-name/po/postgres-language-server/package.nix
> @@ -8,12 +8,12 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "postgres-language-server";
> -  version = "0.20.0";
> +  version = "0.21.0";
>  
>    src = fetchgit {

```
src = fetchFromGitHub {
  owner = "supabase-community";
  repo = "postgres-language-server";
  tag = finalAttrs.version;
  hash = "...";
};
```

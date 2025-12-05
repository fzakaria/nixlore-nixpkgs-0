From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Fri, 05 Dec 2025 12:34:15 +0000
Message-ID: <465302.rc2592545234@nixpkgs.nixlore.dev>
In-Reply-To: <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev> <465302.patch.efd21ac08bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#discussion_r2592545234
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protols/package.nix b/pkgs/by-name/pr/protols/package.nix
> @@ -17,6 +18,8 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-q3GMizdBupQSMVCuRqLjuw0Mof1q3UYOdUBugmrTDMU=";
>  
> +  FALLBACK_INCLUDE_PATH = "${pkgs.protobuf}/include";

```suggestion
  env.FALLBACK_INCLUDE_PATH = "${protobuf}/include";
```

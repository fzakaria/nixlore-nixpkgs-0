From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.5.11 -> 1.6.5
Date: Sun, 12 Oct 2025 14:09:28 +0000
Message-ID: <448767.rc2424150239@nixpkgs.nixlore.dev>
In-Reply-To: <448767.patch.bf281c646d63@nixpkgs.nixlore.dev>
References: <448767@nixpkgs.nixlore.dev> <448767.patch.bf281c646d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448767#discussion_r2424150239
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
> @@ -42,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    offlineCache = yarn-berry.fetchYarnBerryDeps {
>      inherit (finalAttrs) src missingHashes;
> -    hash = "sha256-k23HzIN8QAkV/IREM5fHHeaMjO+cIthpLNrLKn4g7tY=";
> +    sha256 = "sha256-5Tl1fDmStw64BbfQ0dUDxAeRCbo/jH9W43WHXv0/BR0=";

```suggestion
    hash = "sha256-5Tl1fDmStw64BbfQ0dUDxAeRCbo/jH9W43WHXv0/BR0=";
```

From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: add zstd and sqlite to inputs
Date: Mon, 09 Nov 2026 13:37:48 +0000
Message-ID: <585444.rc4513319637@nixpkgs.nixlore.dev>
In-Reply-To: <585444.patch.b5a9964f8d47@nixpkgs.nixlore.dev>
References: <585444@nixpkgs.nixlore.dev> <585444.patch.b5a9964f8d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585444#discussion_r4513319637
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
> @@ -40,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    buildInputs = [
>      openssl
> +    zstd
> +    sqlite.dev

```suggestion
    (lib.getDev sqlite)
```
nit

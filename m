From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2026.10 -> 2026.10.1
Date: Wed, 09 Dec 2026 11:24:40 +0000
Message-ID: <599786.rc4855708831@nixpkgs.nixlore.dev>
In-Reply-To: <599786.patch.62c21a1e62da@nixpkgs.nixlore.dev>
References: <599786@nixpkgs.nixlore.dev> <599786.patch.62c21a1e62da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599786#discussion_r4855708831
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
> @@ -49,6 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    buildInputs = [
>      openssl

```suggestion
```

(and from the `callPackage` arguments at the top) looks like the openssl dependency is gone (or has been for a while? 2026.10 on my system doesn't link to libssl or libcrypto either), since `openssl-sys` isn't in Cargo.lock

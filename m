From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: enable rust support
Date: Sun, 27 Sep 2026 12:52:44 +0000
Message-ID: <567405.rc4115407759@nixpkgs.nixlore.dev>
In-Reply-To: <567405.patch.6e9e4313d59b@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev> <567405.patch.6e9e4313d59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405#discussion_r4115407759
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
> @@ -24,13 +33,17 @@ stdenvNoLibc.mkDerivation (finalAttrs: {
>      repo = "wasi-libc";
>      tag = "wasi-sdk-${finalAttrs.version}";
>      hash = "sha256-iP/SFYvO8zQMwwbY4VvIboO+Kx195L9brpMq8cbsA7c=";

```
$ nix-build -A wasilibc.src --check
error: hash mismatch in fixed-output derivation '/nix/store/v7jcvqnahz3l5d9c6n8rg8y0bdar83lr-source.drv':
           likely URL: (unknown)
            specified: sha256-iP/SFYvO8zQMwwbY4VvIboO+Kx195L9brpMq8cbsA7c=
                  got: sha256-7SL/205NkcbJvGsNYX3tjOjwM418y7z0QCUe4WDu4ls=
        expected path: /nix/store/q6ck9ffigqyqzh4jz87ixi5gf95v1882-source
             got path: /nix/store/8vkcijkxfm86qhraw3kbmn1g3g30i92q-source
```
😉

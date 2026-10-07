From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garage: use system-libs instead of bundled-libs
Date: Wed, 07 Oct 2026 21:00:35 +0000
Message-ID: <571119.rc4211933204@nixpkgs.nixlore.dev>
In-Reply-To: <571119.patch.47c669f68097@nixpkgs.nixlore.dev>
References: <571119@nixpkgs.nixlore.dev> <571119.patch.47c669f68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571119#discussion_r4211933204
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -43,19 +47,29 @@ let
>        ];
>  
>        buildInputs = [
> +        libsodium
> +        lmdb

```suggestion
```

As far as i can tell having lmdb as an input doesn't meaningfull change the build result and it's still using the vendored version. Sorry for not realizing that earlier.

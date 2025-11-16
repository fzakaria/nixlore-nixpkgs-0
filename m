From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 16 Nov 2025 03:35:47 +0000
Message-ID: <455889.rc2531107587@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2531107587
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +      substituteInPlace "$out"/lib/pkgconfig/rocksdb.pc \
> +        --replace '="''${prefix}//' '="/'
> +    fi
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://rocksdb.org";
> +    description = "A library that provides an embeddable, persistent key-value store for fast storage";

```suggestion
    description = "Library that provides an embeddable, persistent key-value store for fast storage";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

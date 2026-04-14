From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fully vendored rocksdb
Date: Tue, 14 Apr 2026 22:33:11 +0000
Message-ID: <509666.rc3082879781@nixpkgs.nixlore.dev>
In-Reply-To: <509666.patch.1cf4c7c37644@nixpkgs.nixlore.dev>
References: <509666@nixpkgs.nixlore.dev> <509666.patch.1cf4c7c37644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509666#discussion_r3082879781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb/default.nix b/pkgs/by-name/ce/ceph/rocksdb/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    homepage = "https://rocksdb.org";
> +    description = "Library that provides an embeddable, persistent key-value store for fast storage";
> +    changelog = "https://github.com/facebook/rocksdb/raw/v${finalAttrs.version}/HISTORY.md";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = with lib.maintainers; [
> +      adev
> +    ];

```suggestion
    inherit (ceph.meta) maintainers;
```

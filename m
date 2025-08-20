From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Wed, 20 Aug 2025 10:10:18 +0000
Message-ID: <432492.rc2287677235@nixpkgs.nixlore.dev>
In-Reply-To: <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev> <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#discussion_r2287677235
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
> @@ -64,6 +66,7 @@ stdenv.mkDerivation rec {
>      ntirpc
>      liburcu
>      nfs-utils
> +    ceph
>    ];

```suggestion    
  ] ++ lib.optional useCeph ceph;
```

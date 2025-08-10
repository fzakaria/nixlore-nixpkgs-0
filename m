From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nfs-ganesha: Build with Ceph and DBus support
Date: Sun, 10 Aug 2025 17:44:04 +0000
Message-ID: <432492.rc2265376789@nixpkgs.nixlore.dev>
In-Reply-To: <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
References: <432492@nixpkgs.nixlore.dev> <432492.patch.49abca3fdee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432492#discussion_r2265376789
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
> @@ -16,6 +16,7 @@
>    flex,
>    nfs-utils,
>    acl,
> +  ceph,

```suggestion
  useCeph ? false,
  ceph,
```
Let's make it optional. This is a backend that pulls in a lot of dependencies.

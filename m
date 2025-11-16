From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sun, 16 Nov 2025 03:28:29 +0000
Message-ID: <455889.rc2531088069@nixpkgs.nixlore.dev>
In-Reply-To: <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev> <455889.patch.e73414dce1b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#discussion_r2531088069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix b/pkgs/by-name/ce/ceph/rocksdb_7_9/default.nix
> @@ -0,0 +1,140 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "rocksdb";
> +  version = "7.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ceph"; # note this is a fork, not the upstream `facebook`
> +    repo = finalAttrs.pname;

```suggestion
    repo = "rocksdb";
```
https://github.com/NixOS/nixpkgs/issues/277994

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Thu, 16 Jul 2026 14:00:39 +0000
Message-ID: <542348.rc3596095893@nixpkgs.nixlore.dev>
In-Reply-To: <542348.patch.55c33258c024@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev> <542348.patch.55c33258c024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#discussion_r3596095893
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -23,7 +23,7 @@
>  
>    # Runtime dependencies
>  
> -  arrow-cpp,
> +  ceph-arrow-cpp,

I feel like keeping the name as-is might help with any random dependencies pulling in a different version of *arrow-cpp*, like a Python library potentially trying to use a different version of the library than Ceph.

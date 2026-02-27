From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update ceph to 20.2.0
Date: Fri, 27 Feb 2026 21:02:23 +0000
Message-ID: <494887.rc2866196411@nixpkgs.nixlore.dev>
In-Reply-To: <494887.patch.f09f6d0abc77@nixpkgs.nixlore.dev>
References: <494887@nixpkgs.nixlore.dev> <494887.patch.f09f6d0abc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494887#discussion_r2866196411
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
> @@ -73,14 +76,15 @@
>    oath-toolkit,
>    openldap,
>    parted,
> -  python311, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
> +  python313, # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)

Given that Python 3.11 and Python 3.12 have issues with PyO3 which require additional patches, and IIRC PyO3 had additional changes intended for 3.13, have those patches landed?
Is the entire subinterpreter issue solved when running Ceph with Python 3.13 without any further patches?

- *Edit*: for reference: #380823

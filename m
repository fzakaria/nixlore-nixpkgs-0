From: "Risa-G" <Risa-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update ceph to 20.2.0
Date: Fri, 27 Feb 2026 22:51:50 +0000
Message-ID: <494887.rc2866543117@nixpkgs.nixlore.dev>
In-Reply-To: <494887.rc2866196411@nixpkgs.nixlore.dev>
References: <494887@nixpkgs.nixlore.dev> <494887.rc2866196411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494887#discussion_r2866543117
X-GitHub-Login: Risa-G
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

That's pretty good to know. I'll get on that

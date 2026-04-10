From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 10 Apr 2026 18:01:56 +0000
Message-ID: <494583.rc3065952843@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3057905517@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3057905517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3065952843
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,406 @@
> [...]
> +  udev,
> +  keyutils,
> +  rdma-core,
> +  rabbitmq-c,
> +  libaio,
> +  libxfs,
> +  liburing,
> +  zfs,

That's fair enough though, if `ceph-volume` uses it, we may want to make sure it's available via a `PATH` wrapper so one can use `ceph-volume` from nixpkgs.

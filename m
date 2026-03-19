From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: dashboard integration tests
Date: Thu, 19 Mar 2026 16:03:14 +0000
Message-ID: <500909.rc2961083986@nixpkgs.nixlore.dev>
In-Reply-To: <500909.rc2956695912@nixpkgs.nixlore.dev>
References: <500909@nixpkgs.nixlore.dev> <500909.rc2956695912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500909#discussion_r2961083986
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -61,6 +61,7 @@ let
>            5;
>        startLimitIntervalSec = 60 * 30; # 30 mins
>  
> +      path = [ ceph.out ];

> I was hoping these might be resolved in #494583 and only the test changes from this PR would be needed.

Yeah, that makes sense! I'll try to look into the wrappers today to see what's needed.

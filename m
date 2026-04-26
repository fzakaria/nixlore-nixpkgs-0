From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: add systemd unit tests
Date: Sun, 26 Apr 2026 17:03:27 +0000
Message-ID: <512912.rc3143829693@nixpkgs.nixlore.dev>
In-Reply-To: <512912.rc3140396467@nixpkgs.nixlore.dev>
References: <512912@nixpkgs.nixlore.dev> <512912.rc3140396467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512912#discussion_r3143829693
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-single-node-systemd.nix b/nixos/tests/ceph-single-node-systemd.nix
> @@ -0,0 +1,306 @@
> [...]
> +          user = "ceph";
> +          group = "ceph";
> +        };
> +        "/run/ceph".d = {
> +          user = "ceph";
> +          group = "ceph";
> +          mode = "0770";
> +        };

[PR is created](https://github.com/NixOS/nixpkgs/pull/513741). Currently in draft state because I didn't run the tests yet, and it's getting too hot to compile Ceph during daytime so I'll be doing that in a few hours when it's cooler.

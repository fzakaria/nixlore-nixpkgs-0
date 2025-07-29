From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ceph 19.2.3
Date: Tue, 29 Jul 2025 21:29:32 +0000
Message-ID: <429445.rc2241057845@nixpkgs.nixlore.dev>
In-Reply-To: <429445.patch.6e2e0153b07d@nixpkgs.nixlore.dev>
References: <429445@nixpkgs.nixlore.dev> <429445.patch.6e2e0153b07d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429445#discussion_r2241057845
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -441,6 +426,7 @@ rec {
>          gtest
>          icu
>          libcap
> +        libnbd

In case anyone's wondering, this is a new upstream dependency from [squid: librbd/migration: add external clusters support + NBD stream](https://redirect.github.com/ceph/ceph/pull/63406).

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 13 Apr 2026 18:43:23 +0000
Message-ID: <494583.rc3075081675@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3070631445@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3070631445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3075081675
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/rocksdb.nix b/pkgs/by-name/ce/ceph/rocksdb.nix
> @@ -0,0 +1,14 @@
> +{
> +  rocksdb,
> +  fetchFromGitHub,
> +}:
> +
> +rocksdb.overrideAttrs rec {

I had another try at compiling against 7.10, alas that still breaks.
Instead I'm vendoring the full package 1:1 in #509666, avoiding any change of the derivation meaning it should be a noop.

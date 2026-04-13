From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 13 Apr 2026 18:16:10 +0000
Message-ID: <494583.rc3074943681@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3070631445@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3070631445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3074943681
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

I see. I'll open a PR for that.

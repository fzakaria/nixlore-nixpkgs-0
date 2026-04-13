From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 13 Apr 2026 17:24:16 +0000
Message-ID: <494583.rc3074683357@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3070631445@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3070631445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3074683357
X-GitHub-Login: nh2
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

@dotlambda I don't fully understand what "add a package instead" means. Can you eleborate or link?

> We don't do `overrideAttrs` anymore.

Where can we learn about that?

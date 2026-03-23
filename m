From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 01:29:32 +0000
Message-ID: <494583.rc2972440161@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972440161
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

I'm wondering if this should be a `makeScopeWithSplicing'` so it works with cross-compilation... What do you think?

EDIT: I'm currently cross-compiling ceph to check if it works or not with the current code

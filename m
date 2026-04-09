From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 09 Apr 2026 14:09:28 +0000
Message-ID: <494583.rc3058414740@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3058414740
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,31 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

Please add an explanatory comment here why we have this and what it's good for.

Ideally with some examples for the overriding that this enables.

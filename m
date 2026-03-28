From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] canokey-qemu: 0-unstable-2023-06-06 -> 0-unstable-2026-03-24, unbreak
Date: Sat, 28 Mar 2026 11:36:56 +0000
Message-ID: <504226.rc3004734439@nixpkgs.nixlore.dev>
In-Reply-To: <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
References: <504226@nixpkgs.nixlore.dev> <504226.patch.7272b6ad4d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504226#discussion_r3004734439
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canokey-qemu/package.nix b/pkgs/by-name/ca/canokey-qemu/package.nix

Given this vendors mbedtls (is there a way to get it not to?) we should probably do the same thing as in https://github.com/NixOS/nixpkgs/pull/504318.

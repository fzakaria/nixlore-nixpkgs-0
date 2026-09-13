From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 261.3 -> 262
Date: Sun, 13 Sep 2026 11:06:50 +0000
Message-ID: <559244.rc3999443150@nixpkgs.nixlore.dev>
In-Reply-To: <559244.patch.87c5c533e6b3@nixpkgs.nixlore.dev>
References: <559244@nixpkgs.nixlore.dev> <559244.patch.87c5c533e6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559244#discussion_r3999443150
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -240,16 +239,6 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0003-add-rootprefix-to-lookup-dir-paths.patch

We can also supposedly drop `./0003-add-rootprefix-to-lookup-dir-paths.patch` (https://github.com/NixOS/nixpkgs/pull/559314) and `./0001-Don-t-try-to-unmount-nix-or-nix-store.patch`(https://github.com/NixOS/nixpkgs/pull/560805), but considering you authored both of those PRs you are almost certainly aware, just commenting here so it doesn't get lost

From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zswap: Address multiple issues with zswap configuration
Date: Fri, 08 May 2026 08:09:26 +0000
Message-ID: <517915.rc3207312812@nixpkgs.nixlore.dev>
In-Reply-To: <517915.patch.1113d0cb1d4c@nixpkgs.nixlore.dev>
References: <517915@nixpkgs.nixlore.dev> <517915.patch.1113d0cb1d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517915#discussion_r3207312812
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/zswap.nix b/nixos/modules/system/boot/zswap.nix

Should this line be guarded with `zpoolSupported` ?

From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 26.06 -> 26.09
Date: Wed, 30 Sep 2026 15:54:21 +0000
Message-ID: <566767.rc4146600366@nixpkgs.nixlore.dev>
In-Reply-To: <566767.rc4134639608@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev> <566767.rc4134639608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767#discussion_r4146600366
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix

> yeah, it looks like upstream uses 15.2.0

That specifically doesnt matter, its about the host GCC that builds the crossgcc. Back when 15 released the toolchain wouldnt build at all in the first place with it.

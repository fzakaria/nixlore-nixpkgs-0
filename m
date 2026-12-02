From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx.rustscheds: link only std's rust-src crates, remap rustc paths
Date: Wed, 02 Dec 2026 07:57:44 +0000
Message-ID: <596011.rc4766382432@nixpkgs.nixlore.dev>
In-Reply-To: <596011.patch.d230bdc958e9@nixpkgs.nixlore.dev>
References: <596011@nixpkgs.nixlore.dev> <596011.patch.d230bdc958e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596011#discussion_r4766382432
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix

I found that setting __CARGO_TESTS_ONLY_SRC_ROOT avoids the need to construct a sysroot. However, I'm not sure if such a hacky workaround is acceptable for nixpkgs.

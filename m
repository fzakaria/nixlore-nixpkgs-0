From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Wed, 01 Jul 2026 16:59:03 +0000
Message-ID: <537057.rc3507749310@nixpkgs.nixlore.dev>
In-Reply-To: <537057.rc3501998817@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev> <537057.rc3501998817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#discussion_r3507749310
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix

Good point, I added both. I'm not sure if the way I'm adding `enableParallelBuilding` is what you had in mind, so let me know if it isn't

From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-cli: 3.0.12 -> 4.0.0
Date: Sun, 17 May 2026 05:11:15 +0000
Message-ID: <521159.c4469416719@nixpkgs.nixlore.dev>
In-Reply-To: <521159@nixpkgs.nixlore.dev>
References: <521159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521159#issuecomment-4469416719
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada could you look into this. 
As platform-tools is now managed by cargo-build-sbf binary I am not sure how to handle this , it will work on systems where nix is 2nd package manager but it wont work on nixos because this changes rust toolchain and modifies system files at runtime .
There are flags for cargo-build-sbf which are interesting like --no-rustup-override , --offline, --patch-binaries-for-nix, --skip-tools-install.
what do i do here?

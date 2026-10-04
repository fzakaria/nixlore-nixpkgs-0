From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools: init at 1.57
Date: Sun, 04 Oct 2026 22:45:49 +0000
Message-ID: <570137.c5985277847@nixpkgs.nixlore.dev>
In-Reply-To: <570137@nixpkgs.nixlore.dev>
References: <570137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570137#issuecomment-5985277847
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is other tool that i am planning to pkg after this pr gets merged `cargo-build-sbf` which has flag "--tools-version" which may take other version of the current pkg `solana-platform-tools` 
my plan to refactor/update the solana-cli pkg and create pkg for cargo-build-sbf and spl-token-cli (these 2 pkgs wont have this many versions because solana pins versions for these 2) 
cargo build sbf depend on solana-platform-tools: this one have recomended version but other versions are permitted so thats why this many versions but i am planning on minimizing/reducing the no of version as we move forward

From: "0xgsvs" <0xgsvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools: init at 1.57
Date: Sun, 04 Oct 2026 23:02:39 +0000
Message-ID: <570137.c5985399882@nixpkgs.nixlore.dev>
In-Reply-To: <570137@nixpkgs.nixlore.dev>
References: <570137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570137#issuecomment-5985399882
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i am planning on maintaining 3 version of solana-cli at a time so if it depends on some tools (with diff versions) i will maintain it.
solana v4.1.* needs cargo-build-sbf 4.1.0 and spl-token-cli v5.6.1
           v4.2.* needs cargo-build-sbf 4.4.0 and spl-token-cli v5.6.1
           v4.3.* needs cargo-build-sbf 4.4.0 and spl-token-cli v5.6.1

and cargo-build-sbf can take solana-platform-tools v1.52 .. v1.57
the recomended platform tool version for cargo build sbf 4.1.0 is v1.54
                                                                    cargo build sbf 4.4.0 is v1.57 
so i dont need to include v1.52,v1.53,v1.55,v1.56  I can remove them but we are just giving users an option if they want 
once solana-cli gets updated these versions will be phased out

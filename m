From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Tue, 02 Sep 2025 01:10:53 +0000
Message-ID: <430623.r3174646846@nixpkgs.nixlore.dev>
In-Reply-To: <430623@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#pullrequestreview-3174646846
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should change `meta.platforms` to at least `[ "x86_64-linux" "i686-linux" "aarch64-linux" ]` since Supreeeme/xrizer@1194151775c4ae37411fc4e72f3fd387ae85ddfa, which would also allow wivrn to build for aarch64-linux

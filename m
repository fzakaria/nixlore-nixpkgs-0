From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: 0.6.8 -> 0.10.0
Date: Thu, 10 Dec 2026 13:36:18 +0000
Message-ID: <599993.r6280848942@nixpkgs.nixlore.dev>
In-Reply-To: <599993@nixpkgs.nixlore.dev>
References: <599993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599993#pullrequestreview-6280848942
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading the [doc](https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance
), I'm still not sure
I feel like it technically does, so I'd rather we add `sourceProvenance = with lib.sourceTypes; [ binaryBytecode fromSource ];`
The goal of this flag is to `helps users who have needs related to build transparency and supply-chain security`

For Rust nightly, there's `env.RUSTC_BOOTSTRAP = true;` that should enable it ([rust doc](https://doc.rust-lang.org/beta/unstable-book/compiler-environment-variables/RUSTC_BOOTSTRAP.html), [nix doc](https://nixos.org/manual/nixpkgs/stable/#using-community-maintained-rust-toolchains))

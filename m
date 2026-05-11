From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Mon, 11 May 2026 17:32:10 +0000
Message-ID: <493084.c4423190517@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-4423190517
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on the conversations in https://github.com/rust-lang/rust/issues/151528, https://github.com/rust-lang/rust/issues/155620, and https://github.com/LibreELEC/LibreELEC.tv/pull/11205, I guess this should go back to making changes in `/compiler/rustc_target/src/spec/targets/` for now.

I couldn't find an example of how to i.e. make a `powerpc64-unknown-linux-gnuabielfv2.rs` that inherits the base settings from `powerpc64-unknown-linux-gnu.rs`, and I didn't plan on learning Rust just to fix a target that I realistically won't even use due to [other issues](https://github.com/NixOS/nixpkgs/pull/295906), so I'd change this PR back to ~ the state of fbac0211781823da3c60a493a340aefafa03e77d if that's fine with everyone?

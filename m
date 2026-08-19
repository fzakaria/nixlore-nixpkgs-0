From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: Adjust stdenv.*Platform.rust.rustcTargetSpec for ELFv2 glibc ppc64
Date: Wed, 19 Aug 2026 02:13:25 +0000
Message-ID: <493084.c5336678405@nixpkgs.nixlore.dev>
In-Reply-To: <493084@nixpkgs.nixlore.dev>
References: <493084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493084#issuecomment-5336678405
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should maybe be possible to just change the target adjustment in `/lib/systems/default.nix` soon: https://github.com/rust-lang/rust/pull/144220

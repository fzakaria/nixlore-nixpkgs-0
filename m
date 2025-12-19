From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] servo: Link against our ICU
Date: Fri, 19 Dec 2025 21:50:36 +0000
Message-ID: <471491.c3676743865@nixpkgs.nixlore.dev>
In-Reply-To: <471491@nixpkgs.nixlore.dev>
References: <471491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471491#issuecomment-3676743865
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, there seems to be an issue with `rustPlatform.bindgenHook` and `rust-bindgen` missing the target triplet fixup from our cc-wrapper. [This also happens when building other projects](https://hydra.nixos.org/build/316408186), so it needs to be addressed on a different layer. And my machine will be busy building & testing other stuff for abit.

I'll address ppc64 compat later, and focus this on just the ICU side for now.

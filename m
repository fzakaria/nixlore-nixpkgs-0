From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: llvmpipe/lavapipe miscompiles on AVX-512 (Zen 4/5) with LLVM 21, fixed in LLVM 22
Date: Fri, 30 Oct 2026 18:15:24 +0000
Message-ID: <581063.c6530183655@nixpkgs.nixlore.dev>
In-Reply-To: <581063@nixpkgs.nixlore.dev>
References: <581063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581063#issuecomment-6530183655
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plan is to switch the global LLVM default to 23 after branch-off: https://github.com/NixOS/nixpkgs/pull/562683

If this continues causing issues on 26.11, we can add an override there.

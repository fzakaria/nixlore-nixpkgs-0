From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Sat, 14 Nov 2026 18:59:18 +0000
Message-ID: <562683.c6882631679@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-6882631679
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regressions: https://hydra.nixos.org/eval/1831384?compare=1831366#tabs-now-fail

notably, other than the expected stuff, im seeing quite a few issues that look like rust-bindgen is producing incorrect code. that (among other issues) would be good investigation.

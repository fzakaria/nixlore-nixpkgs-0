From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Fri, 27 Mar 2026 16:27:41 +0000
Message-ID: <503891.c4143776330@nixpkgs.nixlore.dev>
In-Reply-To: <503891@nixpkgs.nixlore.dev>
References: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891#issuecomment-4143776330
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thank you for those updates. I've made a couple more small tweaks and verified that I can correctly cross-compile for aarch64 now because of them, e.g. with  `nix build -L .#pkgsCross.aarch64-multiplatform.suitesparse`, which was broken before.

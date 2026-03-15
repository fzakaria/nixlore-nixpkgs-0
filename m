From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sun, 15 Mar 2026 21:26:55 +0000
Message-ID: <463720.r3950667771@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#pullrequestreview-3950667771
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After the recent changes, builds without `cargoBuildFlags = [ "--target wasm32-wasip1" ];` pass for me too and the package works normal

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>

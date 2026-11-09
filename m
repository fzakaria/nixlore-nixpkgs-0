From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Mon, 09 Nov 2026 22:39:46 +0000
Message-ID: <584909.rc4518834638@nixpkgs.nixlore.dev>
In-Reply-To: <584909.rc4506443543@nixpkgs.nixlore.dev>
References: <584909@nixpkgs.nixlore.dev> <584909.rc4506443543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909#discussion_r4518834638
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasm-tools/default.nix b/pkgs/development/python-modules/wasm-tools/default.nix

Yes, I think it avoids depending on the real `pytest-cov` and running it during tests. It's just a naive shim.

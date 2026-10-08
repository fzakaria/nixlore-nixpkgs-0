From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flashinfer-python: 0.6.4 -> 0.7.1
Date: Thu, 08 Oct 2026 19:54:06 +0000
Message-ID: <526691.c6067889537@nixpkgs.nixlore.dev>
In-Reply-To: <526691@nixpkgs.nixlore.dev>
References: <526691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526691#issuecomment-6067889537
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/571847 applied, this builds on x86_64-linux (`nix-build -A pkgsCuda.cudaPackages_13_2.pkgs.python3Packages.flashinfer-python`). It does also work but my testing is with additional patch to add the jit-cache package and consume in vLLM.

Curious if you think there are other blockers to merging @GaetanLepage

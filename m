From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: tidy dependencies
Date: Sat, 29 Aug 2026 06:00:33 +0000
Message-ID: <557539.c5460703540@nixpkgs.nixlore.dev>
In-Reply-To: <557539@nixpkgs.nixlore.dev>
References: <557539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557539#issuecomment-5460703540
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cpuSupport` build kills my machine, `cudaSupport` build is already marked as broken, `nix build` succeeds for `rocmSupport`, but listing packages with `nixpkgs-review` kills my machine, had to give the package name. GHA runner dies on any build.

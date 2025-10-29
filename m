From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.warp-lang: 1.9.0 -> 1.9.1, fix build
Date: Wed, 29 Oct 2025 15:46:54 +0000
Message-ID: <456471.c3462376435@nixpkgs.nixlore.dev>
In-Reply-To: <456471@nixpkgs.nixlore.dev>
References: <456471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456471#issuecomment-3462376435
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `--show-trace --trace-verbose` since that will print the failed assertions.

EDIT: make sure you’re setting config.cudaSupport as well when you instantiate Nixpkgs

From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: 0.13.0 -> 0.14.0
Date: Tue, 20 Jan 2026 20:03:51 +0000
Message-ID: <481897.r3684063900@nixpkgs.nixlore.dev>
In-Reply-To: <481897@nixpkgs.nixlore.dev>
References: <481897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481897#pullrequestreview-3684063900
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, I'm smoke testing it now with (pending build completion)
~~~~bash
nix-shell --pure \
--arg config '{ allowUnfree = true; cudaSupport = true; }' \
--include nixpkgs=https://github.com/GaetanLepage/nixpkgs/archive/update/python3Packages.vllm.tar.gz \
--packages python313Packages.vllm \
--run "vllm --version"
~~~~

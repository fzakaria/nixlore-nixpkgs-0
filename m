From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenspeed-triton: patch CMakeLists to fix build failure
Date: Thu, 06 Aug 2026 14:38:35 +0000
Message-ID: <549770.c5206192361@nixpkgs.nixlore.dev>
In-Reply-To: <549770@nixpkgs.nixlore.dev>
References: <549770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549770#issuecomment-5206192361
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`kserve` `torchrl` both depend on `vllm` but `vllm` has non-`tokenspeed-triton` failures so these 3 packages are failing to build for 3.13 and 3.14.

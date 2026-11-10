From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.tests.cuda-library-samples: build on aarch64-linux
Date: Tue, 10 Nov 2026 01:14:04 +0000
Message-ID: <575529.r5835215022@nixpkgs.nixlore.dev>
In-Reply-To: <575529@nixpkgs.nixlore.dev>
References: <575529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575529#pullrequestreview-5835215022
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Attribute values may throw during evaluation -- please use nix-eval-jobs or iets.

We aim to have the same attribute names on every platform; filtering removes that property. As an example, look at how release-lib.nix is implemented -- it relies on that property.

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Load root profile in nspawn tests
Date: Mon, 22 Jun 2026 16:31:18 +0000
Message-ID: <534299.rc3453883907@nixpkgs.nixlore.dev>
In-Reply-To: <534299.r4546136445@nixpkgs.nixlore.dev>
References: <534299@nixpkgs.nixlore.dev> <534299.r4546136445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534299#discussion_r3453883907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/container-root-profile.nix b/nixos/tests/nixos-test-driver/container-root-profile.nix

Can this go into the existing `simple-container` test instead? The marginal cost to run an additional test is not zero.

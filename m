From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Load root profile in nspawn tests
Date: Mon, 22 Jun 2026 16:43:51 +0000
Message-ID: <534299.rc3453954030@nixpkgs.nixlore.dev>
In-Reply-To: <534299.rc3453883907@nixpkgs.nixlore.dev>
References: <534299@nixpkgs.nixlore.dev> <534299.rc3453883907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534299#discussion_r3453954030
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/container-root-profile.nix b/nixos/tests/nixos-test-driver/container-root-profile.nix

I moved it into the `simple-container` test even if that test loses its eponymous simplicity in the process. Thought about whether to move it into the `nixos-test-driver.containers` test, but that one requires `/dev/net` and won't be run on Hydra.

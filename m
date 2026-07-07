From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Tue, 07 Jul 2026 11:53:51 +0000
Message-ID: <539206.c4903477779@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4903477779
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests `nix-build --attr pkgs.zipline.passthru.tests` failed with this patch too :(

That's weird. Can you reproduce this? [`ec75beb`](https://github.com/Defelo/nixpkgs/commit/ec75beb168f3eff0fb5f382017e26105ce0c5fd3) works on both my local `x86_64-linux` machine and on the `x86_64-linux` and `aarch64-linux` community builders (`nix build github:Defelo/nixpkgs/ec75beb168f3eff0fb5f382017e26105ce0c5fd3#nixosTests.zipline`).

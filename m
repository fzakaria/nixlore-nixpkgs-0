From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd_3_4: 3.4.28 -> 3.4.37
Date: Sun, 10 Aug 2025 20:29:03 +0000
Message-ID: <430420.c3172873371@nixpkgs.nixlore.dev>
In-Reply-To: <430420@nixpkgs.nixlore.dev>
References: <430420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430420#issuecomment-3172873371
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be nice if the nixos test gets a different maintainer too I think. We should probably factor it out into a package test that can be run for each version of etcd, and then the "default" version as a toplevel nixostest. Then we could do `nix-build -A etcd_3_4.passthru.tests`...

From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.332.0 -> 2.333.1
Date: Tue, 07 Apr 2026 09:16:03 +0000
Message-ID: <506237.c4197871530@nixpkgs.nixlore.dev>
In-Reply-To: <506237@nixpkgs.nixlore.dev>
References: <506237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506237#issuecomment-4197871530
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding darwin: Yes but no:

With `sandbox = relaxed` in the nix.conf, tests fail indeed. But with the (still default) `sandbox = false`, the tests pass.

IIRC, Hydra also builds the darwin packages without sandbox.
I can offer to add a `__noChroot = true` to the derivation as a guidance for relaxed-sandbox systems as a short-term workaround.

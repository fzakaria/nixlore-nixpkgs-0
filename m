From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERR_PNPM_NO_OFFLINE_TARBALL for various PNPM packages
Date: Mon, 28 Jul 2025 10:54:30 +0000
Message-ID: <426636.c3126670961@nixpkgs.nixlore.dev>
In-Reply-To: <426636@nixpkgs.nixlore.dev>
References: <426636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426636#issuecomment-3126670961
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terlar indeed it's not fixed, my next best guess is the first patch-shebangs PR introduced 2 bugs and only 1 was fixed, unfortunate.

Tonight I'll run a build to confirm this and look more deeply into the problem.

A broken build on Hydra with this error: https://hydra.nixos.org/build/303726404/nixlog/1

Meanwhile, any idea why https://github.com/NixOS/nixpkgs/pull/414448 broke this for PNPM which is not fixed by https://github.com/NixOS/nixpkgs/pull/423137? cc people involved in those PRs: @DavHau @trofi @K900 @adamcstephens

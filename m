From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tetrio-plus: 0.27.7 -> 0.28.1, update tpsecore wasm source, tpsecore: 0.1.1 -> 0.1.1-unstable-2026-04-06
Date: Thu, 27 Aug 2026 22:07:36 +0000
Message-ID: <557179.r5046077761@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179#pullrequestreview-5046077761
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'll try to test this later but looks fine, just passing `--target` works??? I thought it would error because the toolchain isn't configured for that target on Nix but might be wrong.

Maybe long term we should built tpsecore from tetrio-plus submodules again, we swapped to a separate package because it would get cached this way .

Reviewed-by: huantianad <huantianad@users.noreply.github.com>

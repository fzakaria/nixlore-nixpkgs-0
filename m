From: "oberth-effect" <oberth-effect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nexusformat: 2.1.0 -> 2.2.0
Date: Sat, 05 Dec 2026 16:22:11 +0000
Message-ID: <597738.r6204347679@nixpkgs.nixlore.dev>
In-Reply-To: <597738@nixpkgs.nixlore.dev>
References: <597738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597738#pullrequestreview-6204347679
X-GitHub-Login: oberth-effect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As far as I can see the aarch64-darwin failure is pre-existing and not caused by this update. The `hdf5plugin` dependency uses  `c-blosc2` which `gen_plugins_corpus` test segfaults on aarch64-darwin. A fix seems to be pending in #591157 / #591727.

Upstream diff 2.1.0 -> 2.2.0 has no dependency changes.

Reviewed-by: oberth-effect <oberth-effect@users.noreply.github.com>

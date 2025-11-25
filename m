From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ersatztv: fix mismatch between environment type firewall port
Date: Tue, 25 Nov 2025 23:05:05 +0000
Message-ID: <464794.rc2561846512@nixpkgs.nixlore.dev>
In-Reply-To: <464794.patch.8a26a5c546a2@nixpkgs.nixlore.dev>
References: <464794@nixpkgs.nixlore.dev> <464794.patch.8a26a5c546a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464794#discussion_r2561846512
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix

Final nit: please split the `runTest` update to a new commit, as the formatting changes are unrelated to the module fix being tested.

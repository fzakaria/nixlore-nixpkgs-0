From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: fix app launch on nix-darwin
Date: Wed, 04 Nov 2026 15:09:07 +0000
Message-ID: <579937.r5770655278@nixpkgs.nixlore.dev>
In-Reply-To: <579937@nixpkgs.nixlore.dev>
References: <579937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579937#pullrequestreview-5770655278
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified by reading: `makeWrapper` (alias of `makeBinaryWrapper` here) bakes in the absolute store path of `ghidraRun`, so the copy made by nix-darwin's `rsync --copy-unsafe-links` no longer depends on its own location. LGTM. Not built on Darwin by me.

Reviewed-by: vringar <vringar@users.noreply.github.com>

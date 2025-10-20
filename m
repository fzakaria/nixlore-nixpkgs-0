From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osv-detector: 0.11.1 -> 0.16.2
Date: Mon, 20 Oct 2025 11:54:07 +0000
Message-ID: <451364.c3421755951@nixpkgs.nixlore.dev>
In-Reply-To: <451364@nixpkgs.nixlore.dev>
References: <451364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451364#issuecomment-3421755951
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream’s test suite relies on snapshot files that require regeneration with UPDATE_SNAPS, which fails in the Nix sandbox. Replace the selective checkFlags skip list with doCheck = false to avoid brittle failures.

The build seems works fine acc. to Hydra (e.g., https://hydra.nixos.org/eval/1819517?filter=osv-detector&compare=1819501&full=).

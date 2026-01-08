From: "basnijholt" <basnijholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdrant: 1.15.5 -> 1.16.3
Date: Thu, 08 Jan 2026 19:59:18 +0000
Message-ID: <465441.c3725523032@nixpkgs.nixlore.dev>
In-Reply-To: <465441@nixpkgs.nixlore.dev>
References: <465441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465441#issuecomment-3725523032
X-GitHub-Login: basnijholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this PR locally on nixos-unstable - builds and works correctly.

Commit using the same version/hashes: https://github.com/basnijholt/dotfiles/commit/c7b878c

@dit7ya @risicle would appreciate a review - this fixes the gcc15/rocksdb build failure blocking qdrant on unstable.

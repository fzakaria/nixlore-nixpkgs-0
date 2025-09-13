From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] immich: 1.140.1 -> 1.142.0
Date: Sat, 13 Sep 2025 01:55:14 +0000
Message-ID: <442486.r3219276550@nixpkgs.nixlore.dev>
In-Reply-To: <442486@nixpkgs.nixlore.dev>
References: <442486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442486#pullrequestreview-3219276550
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit https://github.com/NixOS/nixpkgs/commit/e424a2978d0e43e78a21823b00a0d4269cce71ce cannot be backported because it breaks haskellPackages.gi-vips.

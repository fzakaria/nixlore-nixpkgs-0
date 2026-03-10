From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.11] python3Packages.pytest-xdist: Disable test_workqueue_ordered_by_input
Date: Tue, 10 Mar 2026 08:11:00 +0000
Message-ID: <498425.c4029473862@nixpkgs.nixlore.dev>
In-Reply-To: <498425@nixpkgs.nixlore.dev>
References: <498425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498425#issuecomment-4029473862
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fsagbuya `nix build nixpkgs/release-25.11#python3Packages.pytest-xdist` builds, do we need to backport ?

Yes. Without the backport it fails in cross-compiling to `armv7l` machines.

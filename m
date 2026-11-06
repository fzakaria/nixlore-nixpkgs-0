From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: drop
Date: Fri, 06 Nov 2026 09:46:27 +0000
Message-ID: <573853.c6681977439@nixpkgs.nixlore.dev>
In-Reply-To: <573853@nixpkgs.nixlore.dev>
References: <573853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573853#issuecomment-6681977439
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Swift update for 6.4.0 was merged #574002. Actually 6.4.2 was also merged #577150. So this PR can be re-opened/undrafted.

Currently swiftc in staging branch still uses ninja_1_11 to build https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix#L131

It was made unconditional in commit https://github.com/NixOS/nixpkgs/commit/0564bf87b0c864e9aa96567f7e1c73676e06b36a, part of the `swift: 6.3.3 -> 6.4.0` PR.

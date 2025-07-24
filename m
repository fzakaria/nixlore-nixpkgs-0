From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-menu: migrate to by-name
Date: Thu, 24 Jul 2025 09:58:01 +0000
Message-ID: <427772.c3112833506@nixpkgs.nixlore.dev>
In-Reply-To: <427772@nixpkgs.nixlore.dev>
References: <427772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427772#issuecomment-3112833506
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed that the commits in this PR, as well as https://github.com/NixOS/nixpkgs/pull/427757, https://github.com/NixOS/nixpkgs/pull/427754 and https://github.com/NixOS/nixpkgs/pull/427572 are split in a non-atomic way: the package does not evaluate after the first commit is applied...

Yeah, reordering the commit to apply in the reverse order (+ moving from `python3Packages.callPackage` to `callPackage` in the refactor) would be better.

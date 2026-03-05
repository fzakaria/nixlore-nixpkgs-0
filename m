From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Thu, 05 Mar 2026 04:21:16 +0000
Message-ID: <494264.c4002088111@nixpkgs.nixlore.dev>
In-Reply-To: <494264@nixpkgs.nixlore.dev>
References: <494264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494264#issuecomment-4002088111
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is closable, now that `ldexpl.c` has been vendored in.

Commit 2113dc202018 did also break `tinycc` (which I found by bisecting) but that has since been fixed. I was able to successfully `nix build .#legacyPackages.x86_64-linux.tinycc` on commit d57e4a39f850f7a029a843406860e5db75d81dd3.

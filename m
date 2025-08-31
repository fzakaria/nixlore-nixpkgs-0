From: "Aras14HD" <Aras14HD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix: update qt5 to qt6
Date: Sun, 31 Aug 2025 13:37:03 +0000
Message-ID: <438901.c3240152469@nixpkgs.nixlore.dev>
In-Reply-To: <438901@nixpkgs.nixlore.dev>
References: <438901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438901#issuecomment-3240152469
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I tested the package separately (separate folder `nix-build -v --keep-failed -E "with import <nixpkgs> {}; callPackage ./default.nix {}"`), and it worked without any problem, but doing it in the dev nixpkgs (`nix-build . -A kiwix`) and it dumps core. Don't know if I am doing anything wrong.

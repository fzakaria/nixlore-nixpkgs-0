From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.hashable: unvendor xxHash
Date: Thu, 31 Jul 2025 10:00:39 +0000
Message-ID: <429804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429804
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See <https://github.com/haskell-unordered-containers/hashable/tree/master/xxHash-0.8.3>. We should be using `pkgs.xxHash` instead. Ideally we make this configurable via a flag upstream…

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429804

From: "MoltenMonster" <MoltenMonster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: use substituters for new packages, without rebuilding with new substituters first
Date: Fri, 07 Nov 2025 09:19:12 +0000
Message-ID: <459413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459413
X-GitHub-Login: MoltenMonster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems conterintuitive: add to `nix.settings.substituters`, `.trusted-substituters`, and `.trusted-public-keys`, rebuild, add the package you want to download the cache for, rebuild again. I was just wondering why a flake was building after adding the subs.

Why not use substituters for new packages without rebuilding first? It's already specified in the configuration you're currently building ... unless I'm really showing my lack of knowledge of nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459413

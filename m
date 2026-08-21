From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: program CLI flags handled from package modules
Date: Fri, 21 Aug 2026 07:21:55 +0000
Message-ID: <554965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554965
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handling of program's CLI flags is a concern that cross-cuts across various consuming environments (NixOS, Home Manager, nix-darwin, ...), as explored in <https://github.com/Lassulus/wrappers>, so given its package-specific nature would seem like a good fit for nixpkgs' package modules.

In essence, environments consuming programs will want to be able to get some `argv`, and we'd want to be able to construct those for a given program given a (somewhat idiomatic) nix module expressing their possible invocations.

A likely first candidate to consume this might be modular services, which explored nix-idiomatic use of CLI flags at #546008.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554965

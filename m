From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decide on a recursive attribute set tree flattening function
Date: Wed, 14 Jun 2023 15:21:01 +0000
Message-ID: <237776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237776
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

All of the PRs below try to add a function that recurses into a tree of attrsets.
Clearly there's a need. What needs to be done is decide on the name and behavior of the function.
The name should fit the established naming conventions. The behavior should probably be biased towards keeping it simple and "composable".
Some discussion seems necessary, hence a new thread in this issue to discuss the new function's details.

 - https://github.com/NixOS/nixpkgs/pull/206965
 - https://github.com/NixOS/nixpkgs/pull/202517
 - https://github.com/NixOS/nixpkgs/pull/221608
 - https://github.com/NixOS/nixpkgs/pull/234615
 - https://github.com/NixOS/nixpkgs/pull/354874
 - https://github.com/NixOS/nixpkgs/pull/387760
 - https://github.com/NixOS/nixpkgs/pull/395160
 - https://github.com/NixOS/nixpkgs/pull/342330

**Metadata**

* homepage URL:
* source URL: `./lib`
* license: mit
* platforms: nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237776

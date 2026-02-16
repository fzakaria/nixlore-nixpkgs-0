From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Mon, 16 Feb 2026 10:01:34 +0000
Message-ID: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIP WIP

Un-Reverts NixOS/nixpkgs#490920, with the necessary fixes. 

Closes #471071, https://github.com/traefik/traefik/issues/12777

TODO: 

-  Update tests
    - [x] Simple 
    - [ ] Complex integration? ... do people see the need for this?
- [x] Rework plugins with new logic introduced in https://github.com/NixOS/nixpkgs/pull/437073

---
GitHub: https://github.com/NixOS/nixpkgs/pull/490985
base-commit: ecee61b4c66d79bca6d56fc6fec3c5716da40a97

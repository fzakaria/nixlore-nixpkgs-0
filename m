From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.evalModules: make finalModules available like extendModules
Date: Mon, 30 Mar 2026 11:31:21 +0000
Message-ID: <504968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504968
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already offer extendModules.

But we have no way to offer the final result in a way that is importable somewhere else.

While this is not usually all that useful for a system config, this would be very useful in making systems of separately evaluated submodules that export other modules to integrate themselves with nixos

e.g. it would allow me to remove mkInstallModule entirely from this project https://github.com/BirdeeHub/nix-wrapper-modules/discussions/370

---

What needs to be updated in the docs and such for this?

---

Should we also export specialArgs from result? Is there any harm in doing so?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504968
base-commit: 6fd66630a52d06acc46212b68304265196056035

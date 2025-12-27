From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchNpmDeps may need some fixes for nodejs 24
Date: Sat, 27 Dec 2025 10:37:21 +0000
Message-ID: <474535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474535
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In current staging-next (https://github.com/NixOS/nixpkgs/pull/471587), some packages with `buildNpmPackage` are failing because npm cannot find some dependencies from cached responses, for example https://hydra.nixos.org/build/317075862

Probably related to nodejs update 22 -> 24: https://github.com/NixOS/nixpkgs/pull/462407

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474535

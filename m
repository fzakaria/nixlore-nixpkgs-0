From: "luojiyin" <luojiyin@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] fix: typos definiton/partiton in amend-repart-definitions.py
Date: Sun, 01 Mar 2026 13:35:18 +0000
Message-ID: <495519.patch.7ae0e29a1065@nixpkgs.nixlore.dev>
In-Reply-To: <495519@nixpkgs.nixlore.dev>
References: <495519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495519/commits/7ae0e29a1065f7f1d1b7812731a350ba9a506453
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2724557996051dcc5f4cc05389336559e52c5042)
---
 nixos/modules/image/amend-repart-definitions.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/image/amend-repart-definitions.py b/nixos/modules/image/amend-repart-definitions.py
index 4ca8c3156f8a..939340266ab7 100644
--- a/nixos/modules/image/amend-repart-definitions.py
+++ b/nixos/modules/image/amend-repart-definitions.py
@@ -1,6 +1,6 @@
 #!/usr/bin/env python
 
-"""Amend systemd-repart definiton files.
+"""Amend systemd-repart definition files.
 
 In order to avoid Import-From-Derivation (IFD) when building images with
 systemd-repart, the definition files created by Nix need to be amended with the
@@ -67,7 +67,7 @@ def main() -> None:
     """Amend the provided repart definitions by adding CopyFiles= instructions.
 
     For each file specified in the `contents` field of a partition in the
-    partiton config file, a `CopyFiles=` instruction is added to the
+    partition config file, a `CopyFiles=` instruction is added to the
     corresponding definition file.
 
     The same is done for every store path of the `closure` field.

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2025-09-29 -> 0-unstable-2026-01-09
Date: Wed, 14 Jan 2026 16:41:32 +0000
Message-ID: <480084.patch.ef464a707cdf@nixpkgs.nixlore.dev>
In-Reply-To: <480084@nixpkgs.nixlore.dev>
References: <480084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480084/commits/ef464a707cdff8c80d9360b9df79e43e3efb25cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index d8c65dd778e3..c9fb6b26e16f 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2025-09-29";
+  version = "0-unstable-2026-01-09";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "39cc80d40b046765a46f77771430622d6e11d179";
-    hash = "sha256-/miHt4AOjaU1iflsjP5Z3TwBygXcfSllUQAxtiTS5pM=";
+    rev = "424667c0603ecae86424961ad7f8dee97e6b134c";
+    hash = "sha256-FzxYm602w2h58g8D9rk8cJAYWgxMJNMngeWUWnpRfdA=";
   };
 
   postPatch = ''

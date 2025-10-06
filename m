From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.notobuilder: 0-unstable-2025-08-20 -> 0-unstable-2025-09-29
Date: Mon, 06 Oct 2025 22:56:00 +0000
Message-ID: <449280.patch.8b5f6fd9d028@nixpkgs.nixlore.dev>
In-Reply-To: <449280@nixpkgs.nixlore.dev>
References: <449280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449280/commits/8b5f6fd9d028b67253b9a9048fbc5fd2eeeb97fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notobuilder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/notobuilder/default.nix b/pkgs/development/python-modules/notobuilder/default.nix
index 7c3c0f6e826d..d8c65dd778e3 100644
--- a/pkgs/development/python-modules/notobuilder/default.nix
+++ b/pkgs/development/python-modules/notobuilder/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage {
   pname = "notobuilder";
-  version = "0-unstable-2025-08-20";
+  version = "0-unstable-2025-09-29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notobuilder";
-    rev = "fb0d6067beee888e6132b50c227da1f051b1ef9f";
-    hash = "sha256-U9NVpXzdzBpgs8LFQJk70vs2dfHg+kD+YzuYZt6zQ5g=";
+    rev = "39cc80d40b046765a46f77771430622d6e11d179";
+    hash = "sha256-/miHt4AOjaU1iflsjP5Z3TwBygXcfSllUQAxtiTS5pM=";
   };
 
   postPatch = ''

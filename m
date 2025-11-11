From: "SandWood Jones" <sandwoodjones@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add sandwoodjones
Date: Tue, 11 Nov 2025 16:52:58 +0000
Message-ID: <460706.patch.ad9edb0b6b45@nixpkgs.nixlore.dev>
In-Reply-To: <460706@nixpkgs.nixlore.dev>
References: <460706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460706/commits/ad9edb0b6b4525b149396504a8cad6597f69335f
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 5 +++++
 pkgs/tools/graphics/nifskope/default.nix | 2 +-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 03079082278c..2f48efe3e618 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23111,6 +23111,11 @@
     githubId = 96694484;
     name = "Sandeep Patel";
   };
+  sandwoodjones = {
+    name = "SandWood Jones";
+    github = "SandWoodJones";
+    githubId = 35671374;
+  };
   sandydoo = {
     name = "Sander";
     github = "sandydoo";
diff --git a/pkgs/tools/graphics/nifskope/default.nix b/pkgs/tools/graphics/nifskope/default.nix
index 20b8d0adb2d3..107f544eb9ce 100644
--- a/pkgs/tools/graphics/nifskope/default.nix
+++ b/pkgs/tools/graphics/nifskope/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://github.com/fo76utils/nifskope";
     description = "Tool for analyzing and editing NetImmerse/Gamebryo '*.nif' files";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.sandwoodjones ];
     platforms = platforms.linux;
     license = licenses.bsd3;
     mainProgram = "NifSkope";

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gcp-storage-emulator: 2024.08.03 -> 2026.07.19
Date: Sun, 20 Sep 2026 06:17:13 +0000
Message-ID: <565143.patch.e8c99a1ca300@nixpkgs.nixlore.dev>
In-Reply-To: <565143@nixpkgs.nixlore.dev>
References: <565143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565143/commits/e8c99a1ca3007bffd0fb0f1bcf2b839d02a8a720
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gcp-storage-emulator/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gcp-storage-emulator/default.nix b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
index 94380f4f5d41..e30bd2a69b97 100644
--- a/pkgs/development/python-modules/gcp-storage-emulator/default.nix
+++ b/pkgs/development/python-modules/gcp-storage-emulator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "gcp-storage-emulator";
-  version = "2024.08.03";
+  version = "2026.07.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oittaa";
     repo = "gcp-storage-emulator";
     tag = "v${version}";
-    hash = "sha256-Lp9Wvod0wSE2+cnvLXguhagT30ax9TivyR8gC/kB7w0=";
+    hash = "sha256-l9zeDcWXr5fB/aIDaOV6wEMmXnOtbydnNkqeGo1b8oA=";
   };
 
   # upstream only sets the real version from GITHUB_REF when its CI builds a tag

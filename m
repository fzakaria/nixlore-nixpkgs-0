From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.senf: 1.5.0-unstable-2024-11-26 -> 1.5.1-unstable-2026-03-20
Date: Tue, 24 Mar 2026 01:20:14 +0000
Message-ID: <502890.patch.b4c9a2f07921@nixpkgs.nixlore.dev>
In-Reply-To: <502890@nixpkgs.nixlore.dev>
References: <502890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502890/commits/b4c9a2f07921674b38e18e7752e1423547a9ea93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/senf/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/senf/default.nix b/pkgs/development/python-modules/senf/default.nix
index c2218e738505..91f261e2538c 100644
--- a/pkgs/development/python-modules/senf/default.nix
+++ b/pkgs/development/python-modules/senf/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage {
   pname = "senf";
-  version = "1.5.0-unstable-2024-11-26";
+  version = "1.5.1-unstable-2026-03-20";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "quodlibet";
     repo = "senf";
-    rev = "b32bb8091f7b46679a23b3f9e9a9157eaa53be95";
-    hash = "sha256-JoFmQkjau8e8EXiJbWS7vnv1FarwerO4vGInosxlNEM=";
+    rev = "fab3fe68dfc384a80accd1e6aec5e22db9db62cf";
+    hash = "sha256-j4vhr9cWG2O0oOYbarJbNpEpcz5yqGJA56/e0NTgmjI=";
   };
 
   nativeCheckInputs = [

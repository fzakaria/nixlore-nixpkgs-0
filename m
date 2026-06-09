From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysdl3: add alfarel as maintainer
Date: Tue, 09 Jun 2026 17:36:24 +0000
Message-ID: <530019.patch.6e189364b442@nixpkgs.nixlore.dev>
In-Reply-To: <530019@nixpkgs.nixlore.dev>
References: <530019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530019/commits/6e189364b4429ff27a18ee842005227fb66c5efd
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysdl3/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
index dbe183eb4368..25e3c848e5b0 100644
--- a/pkgs/development/python-modules/pysdl3/default.nix
+++ b/pkgs/development/python-modules/pysdl3/default.nix
@@ -96,7 +96,10 @@ buildPythonPackage rec {
     description = "Pure Python wrapper for SDL3";
     homepage = "https://github.com/Aermoss/PySDL3";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jansol ];
+    maintainers = with lib.maintainers; [
+      jansol
+      alfarel
+    ];
     platforms = [
       "aarch64-linux"
       "x86_64-linux"

From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipcl: meta fixes
Date: Mon, 06 Jul 2026 17:46:12 +0000
Message-ID: <539026.patch.cf93f69434ff@nixpkgs.nixlore.dev>
In-Reply-To: <539026@nixpkgs.nixlore.dev>
References: <539026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539026/commits/cf93f69434ff770ce613099bf123dcc89f44939e
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pipcl/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pipcl/default.nix b/pkgs/development/python-modules/pipcl/default.nix
index 44a11dfafd3f..fab9337f4472 100644
--- a/pkgs/development/python-modules/pipcl/default.nix
+++ b/pkgs/development/python-modules/pipcl/default.nix
@@ -26,9 +26,10 @@ buildPythonPackage (finalAttrs: {
   ];
 
   meta = {
-    description = "Python packaging operations for use by a `setup.py";
+    description = "Python packaging operations for use by setup.py";
     homepage = "https://github.com/ArtifexSoftware/pipcl";
-    license = lib.licenses.agpl3Plus;
+    changelog = "https://github.com/ArtifexSoftware/pipcl/blob/${finalAttrs.src.tag}/README.rst#changelog";
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ sarahec ];
   };
 })

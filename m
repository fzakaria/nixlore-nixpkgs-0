From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.monty: add myself as maintainer
Date: Tue, 18 Aug 2026 18:10:10 +0000
Message-ID: <554003.patch.f7f53f59dfe9@nixpkgs.nixlore.dev>
In-Reply-To: <554003@nixpkgs.nixlore.dev>
References: <554003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554003/commits/f7f53f59dfe9a97d1b17ff847470936b0ed8bbfb
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 71540c34181e..1fc1a269a5d8 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -112,6 +112,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/materialyzeai/monty";
     changelog = "https://github.com/materialyzeai/monty/releases/tag/${src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ psyanticy ];
+    maintainers = with lib.maintainers; [
+      psyanticy
+      berquist
+    ];
   };
 }

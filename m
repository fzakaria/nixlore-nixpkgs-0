From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bbot: Add robsliwi as maintainer
Date: Sun, 08 Mar 2026 19:59:58 +0000
Message-ID: <498006.patch.ef8e8232e9cb@nixpkgs.nixlore.dev>
In-Reply-To: <498006@nixpkgs.nixlore.dev>
References: <498006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498006/commits/ef8e8232e9cb6134447163f4e862cd6a673b2f4a
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbot/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index e50168586d4b..5359e79cbf97 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -70,7 +70,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "OSINT automation for hackers";
     homepage = "https://pypi.org/project/bbot/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
+    maintainers = with lib.maintainers; [
+      fab
+      robsliwi
+    ];
     mainProgram = "bbot";
   };
 })

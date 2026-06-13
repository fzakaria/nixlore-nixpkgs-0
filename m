From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmldiff: 2.6.3 -> 3.0
Date: Sat, 13 Jun 2026 03:58:14 +0000
Message-ID: <531227.patch.e71e0151827a@nixpkgs.nixlore.dev>
In-Reply-To: <531227@nixpkgs.nixlore.dev>
References: <531227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531227/commits/e71e0151827a9385e90652852460f22a75b1f34c
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmldiff/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmldiff/package.nix b/pkgs/by-name/xm/xmldiff/package.nix
index 4eccca0ffc50..767ee9794a54 100644
--- a/pkgs/by-name/xm/xmldiff/package.nix
+++ b/pkgs/by-name/xm/xmldiff/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.6.3";
+  version = "3.0";
   src = fetchFromGitHub {
     owner = "Shoobx";
     repo = "xmldiff";
     rev = version;
-    hash = "sha256-qn8gGultTSNKPUro6Ap4xJGcbpxV+lKgZFpKvyPdhtc=";
+    hash = "sha256-hRzu4rLOqLl64phMSlfomh0uwxlthSnhHUmUwxjU/ww=";
   };
 in
 python3.pkgs.buildPythonApplication {

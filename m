From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmldiff: 2.6.3 -> 3.0
Date: Thu, 25 Jun 2026 05:49:57 +0000
Message-ID: <535146.patch.e95dfc54b1db@nixpkgs.nixlore.dev>
In-Reply-To: <535146@nixpkgs.nixlore.dev>
References: <535146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535146/commits/e95dfc54b1db6df9481e2ff2e1ca6f9c2fc942c8
X-GitHub-Login: r-ryantm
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

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/52] libxml2Python: update inherit statement to spliced python3Packages set
Date: Mon, 27 Apr 2026 22:10:01 +0000
Message-ID: <514227.patch.e7e774e4b462@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/e7e774e4b462c2221b0d54c0fedfc5adc13e1f68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39de515f9af7..04b07b6644a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6736,7 +6736,7 @@ with pkgs;
 
   libxml2Python =
     let
-      inherit (python3.pkgs) libxml2;
+      inherit (python3Packages) libxml2;
     in
     pkgs.buildEnv {
       # slightly hacky

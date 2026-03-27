From: "yanmaani" <yanmaani@cock.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add yanmaani
Date: Fri, 27 Mar 2026 21:19:54 +0000
Message-ID: <504229.patch.009c9537b1c2@nixpkgs.nixlore.dev>
In-Reply-To: <504229@nixpkgs.nixlore.dev>
References: <504229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504229/commits/009c9537b1c295529a61d3980d7605daf19898f7
X-GitHub-Login: yanmaani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 5 +++++
 pkgs/by-name/id/ida-pro/package.nix | 5 ++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08392e400e6e..a408d933421b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29648,6 +29648,11 @@
     github = "yanganto";
     githubId = 10803111;
   };
+  yanmaani = {
+    github = "yanmaani";
+    githubId = 68476452;
+    name = "Yanmaani";
+  };
   yannham = {
     github = "yannham";
     githubId = 6530104;
diff --git a/pkgs/by-name/id/ida-pro/package.nix b/pkgs/by-name/id/ida-pro/package.nix
index a69eda574a90..30a7c334a993 100644
--- a/pkgs/by-name/id/ida-pro/package.nix
+++ b/pkgs/by-name/id/ida-pro/package.nix
@@ -163,7 +163,10 @@ pkgs.stdenv.mkDerivation rec {
     homepage = "https://hex-rays.com/ida-pro/";
     license = licenses.unfree;
     mainProgram = "ida";
-    maintainers = with maintainers; [ msanft ];
+    maintainers = with maintainers; [
+      msanft
+      yanmaani
+    ];
     platforms = [ "x86_64-linux" ]; # Right now, the installation script only supports Linux.
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };

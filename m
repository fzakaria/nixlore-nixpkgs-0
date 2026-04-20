From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] storrent: 0-unstable-2023-01-14 -> 0-unstable-2026-01-08
Date: Mon, 20 Apr 2026 17:14:29 +0000
Message-ID: <511802.patch.aa347d6855fa@nixpkgs.nixlore.dev>
In-Reply-To: <511802@nixpkgs.nixlore.dev>
References: <511802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511802/commits/aa347d6855fab890b9199acb3271630a3f431e35
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/storrent/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/st/storrent/package.nix b/pkgs/by-name/st/storrent/package.nix
index c2ca35ca631b..6babcbd5f87d 100644
--- a/pkgs/by-name/st/storrent/package.nix
+++ b/pkgs/by-name/st/storrent/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule {
   pname = "storrent";
-  version = "0-unstable-2023-01-14";
+  version = "0-unstable-2026-01-08";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "storrent";
-    rev = "86270ee777a19a521f8898a179485e0347f90ce0";
-    hash = "sha256-JYNtuyk4hhe1jZgY/5Bz91Ropdw/U7n1VKHYkdUjZ0I=";
+    rev = "7d7d956c3b7bc1c51a2a4ed5b6925d717fc280ff";
+    hash = "sha256-yAWKz85EqIJis+K4qP+5aOnx2YrhRx0+LPAAEawUUsU=";
   };
 
-  vendorHash = "sha256-iPKZPXsa6ya29N/u9QYd5LAm42+FtHZLGStRDxsAxe4=";
+  vendorHash = "sha256-/m+U4UsofU0vOFMh+omRzn/DWqr3ghgIl+a4v1foGjY=";
 
   ldflags = [
     "-s"

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nucleus: 1 -> 2
Date: Fri, 14 Nov 2025 10:18:24 +0000
Message-ID: <461531.patch.e66c15acbbbe@nixpkgs.nixlore.dev>
In-Reply-To: <461531@nixpkgs.nixlore.dev>
References: <461531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461531/commits/e66c15acbbbe11d6b9da4386f7fd8e6e61f90bef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nucleus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nucleus/package.nix b/pkgs/by-name/nu/nucleus/package.nix
index 1de65f7de02d..219dd6b953b4 100644
--- a/pkgs/by-name/nu/nucleus/package.nix
+++ b/pkgs/by-name/nu/nucleus/package.nix
@@ -14,7 +14,7 @@
   nix-update-script,
 }:
 let
-  version = "1";
+  version = "2";
 in
 python3Packages.buildPythonApplication {
   pname = "nucleus";
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication {
     owner = "lo-vely";
     repo = "nucleus";
     tag = "v${version}";
-    hash = "sha256-8y3sbtfq4hZuEwReduIkud91SOj9XrURrZRUs2M74mQ=";
+    hash = "sha256-VBKeHKmNYB2P3x+C7HOzXHjkuUqR6GWoHihAXxhV0wY=";
   };
 
   nativeBuildInputs = [

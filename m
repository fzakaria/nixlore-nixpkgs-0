From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rclone: 1.75.2 -> 1.76.0 https://rclone.org/changelog/#v1-76-0-2026-11-06
Date: Sat, 07 Nov 2026 08:57:58 +0000
Message-ID: <584337.patch.795e2ce42742@nixpkgs.nixlore.dev>
In-Reply-To: <584337@nixpkgs.nixlore.dev>
References: <584337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584337/commits/795e2ce42742fcb49e1c26dddb61efecbed228b9
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rclone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
index 98cb9c59e727..a05db9ea9276 100644
--- a/pkgs/by-name/rc/rclone/package.nix
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "rclone";
-  version = "1.75.2";
+  version = "1.76.0";
 
   outputs = [
     "out"
@@ -27,10 +27,10 @@ buildGoModule (finalAttrs: {
     owner = "rclone";
     repo = "rclone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ozJL6btCki2PPdrRe6VBCpPi4S2yX49pQOg6+XEqi+o=";
+    hash = "sha256-QHmiqASFr4ZJQE+QsSXEbIlgNfsw8iOVvBLdl57bbDQ=";
   };
 
-  vendorHash = "sha256-BGTvk3Ofa2R+LSHmZj28ZJdbdOZTNZTiRlepm6GNdlA=";
+  vendorHash = "sha256-+08M76VSLYFZjblRMFXg925k0qOzW25By0YyeIOLNo4=";
 
   subPackages = [ "." ];
 

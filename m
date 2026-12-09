From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rclone: 1.76.0 -> 1.76.1
Date: Wed, 09 Dec 2026 22:08:15 +0000
Message-ID: <600049.patch.0b4aeb8fceb3@nixpkgs.nixlore.dev>
In-Reply-To: <600049@nixpkgs.nixlore.dev>
References: <600049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600049/commits/0b4aeb8fceb3e80cc81124ca8cc88b4e63c493c3
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209220815.JBR67z56gKKmw0sXznKJmKL9h-UBdsfcmtuhyMQLNtg@z>

* resolve multiple CVEs (related to go and dependencies)
* diff: https://github.com/rclone/rclone/compare/v1.76.0...v1.76.1
* changelog: https://rclone.org/changelog/#v1-76-1-2026-12-09
---
 pkgs/by-name/rc/rclone/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rc/rclone/package.nix b/pkgs/by-name/rc/rclone/package.nix
index a05db9ea9276..1f88fcc6f372 100644
--- a/pkgs/by-name/rc/rclone/package.nix
+++ b/pkgs/by-name/rc/rclone/package.nix
@@ -16,7 +16,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "rclone";
-  version = "1.76.0";
+  version = "1.76.1";
 
   outputs = [
     "out"
@@ -27,10 +27,10 @@ buildGoModule (finalAttrs: {
     owner = "rclone";
     repo = "rclone";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QHmiqASFr4ZJQE+QsSXEbIlgNfsw8iOVvBLdl57bbDQ=";
+    hash = "sha256-M3owQfXqx9MOiEeKKQ/JpEThtvCXYdSF1JeaunUW9uQ=";
   };
 
-  vendorHash = "sha256-+08M76VSLYFZjblRMFXg925k0qOzW25By0YyeIOLNo4=";
+  vendorHash = "sha256-mIppYNaKFC7YioPlcM038uJLzibs25KhyqaidbPq0SM=";
 
   subPackages = [ "." ];
 

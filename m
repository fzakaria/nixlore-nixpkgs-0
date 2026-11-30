From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nerva: 1.84.6 -> 1.87.0
Date: Mon, 30 Nov 2026 17:46:03 +0000
Message-ID: <595682.patch.8eddbb872463@nixpkgs.nixlore.dev>
In-Reply-To: <595682@nixpkgs.nixlore.dev>
References: <595682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595682/commits/8eddbb87246321e70ea4ebbd842c86a08a219dcf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerva/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nerva/package.nix b/pkgs/by-name/ne/nerva/package.nix
index e7b86c2fabb1..e5015a7c3d03 100644
--- a/pkgs/by-name/ne/nerva/package.nix
+++ b/pkgs/by-name/ne/nerva/package.nix
@@ -6,16 +6,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "nerva";
-  version = "1.84.6";
+  version = "1.87.0";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "nerva";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IzxYEqdIraQfKhjWZBEcs9NOKiXqk3Sd8hYIxs9abIQ=";
+    hash = "sha256-qh1geLXSQxQy1KD9ERWQpdpmhIDpLTXrviK63spRs2c=";
   };
 
-  vendorHash = "sha256-Fjxs+JKq9Lv9wBQEjvSlEw9cpgm/Ye1l4iqdjRa8+X8=";
+  vendorHash = "sha256-WZ3WVvxO0FJ3/VfH5jibgQZX1ktTs6K8O49A9WkjQ28=";
 
   ldflags = [
     "-s"

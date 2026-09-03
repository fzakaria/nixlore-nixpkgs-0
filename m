From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sql-proxy: 2.25.3 -> 2.28.1
Date: Thu, 03 Sep 2026 22:52:33 +0000
Message-ID: <559686.patch.e49ca9dd7d7f@nixpkgs.nixlore.dev>
In-Reply-To: <559686@nixpkgs.nixlore.dev>
References: <559686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559686/commits/e49ca9dd7d7f3d4dd4f4814f2a1cde5766fd804e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sql-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sql-proxy/package.nix b/pkgs/by-name/go/google-cloud-sql-proxy/package.nix
index 965ba1b27ae4..e26ab5e174e4 100644
--- a/pkgs/by-name/go/google-cloud-sql-proxy/package.nix
+++ b/pkgs/by-name/go/google-cloud-sql-proxy/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "google-cloud-sql-proxy";
-  version = "2.25.3";
+  version = "2.28.1";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "cloud-sql-proxy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-e9Koj9J3sOxTuuHb0EDS/Ca4SW+EibEQLgitoW8eCU8=";
+    hash = "sha256-qmEzta/QJu3+35UFT4yFnZIXac4GjVTOOZDJYxE5PvA=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-ec+6GZ+ET2fs6hE1wndzOHdLtmDcuRq7++S1Z+6MsL4=";
+  vendorHash = "sha256-cIw8adpdsR7JrRo0GTlbMTWStnMPNTjY3rgeUI+oSI0=";
 
   checkFlags = [
     "-short"

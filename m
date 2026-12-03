From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpx: 1.12.0 -> 1.13.0
Date: Thu, 03 Dec 2026 08:19:11 +0000
Message-ID: <596975.patch.661f1ce5cdb2@nixpkgs.nixlore.dev>
In-Reply-To: <596975@nixpkgs.nixlore.dev>
References: <596975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596975/commits/661f1ce5cdb2729fa7652a21d2c0e3cd8cd365b7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/httpx/compare/v1.12.0...v1.13.0

Changelog: https://github.com/projectdiscovery/httpx/releases/tag/v1.13.0
---
 pkgs/by-name/ht/httpx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httpx/package.nix b/pkgs/by-name/ht/httpx/package.nix
index fa3277600307..79c3a55cd973 100644
--- a/pkgs/by-name/ht/httpx/package.nix
+++ b/pkgs/by-name/ht/httpx/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "httpx";
-  version = "1.12.0";
+  version = "1.13.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "httpx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qUzHGw5jzqNkea5rfdz31A6QunWpQlkjQz2/vi2uYfA=";
+    hash = "sha256-RIenjO9XQh8+MSYsH/mL9jPyKirlhOR7qoodV+G7Al8=";
   };
 
-  vendorHash = "sha256-DZ09vjgmKO5dHN2w+YCQrMlkxOCNWunkIcmVNMZek9o=";
+  vendorHash = "sha256-jzqNVJHL+trijF7hJphDGsz/Zi4q17Mr8+Jt7ofXGt0=";
 
   subPackages = [ "cmd/httpx" ];
 

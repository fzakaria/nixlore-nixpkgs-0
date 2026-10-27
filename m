From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snphost: 0.7.0 -> 0.8.0
Date: Tue, 27 Oct 2026 01:35:15 +0000
Message-ID: <579480.patch.c98b616c6510@nixpkgs.nixlore.dev>
In-Reply-To: <579480@nixpkgs.nixlore.dev>
References: <579480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579480/commits/c98b616c65109c178def0ad23a80c7ff0cf69e5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snphost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index 8d6566fdffad..8eb72fe77815 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snphost";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snphost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ztYKXZXhc+Fci8WvAyMWwdjurXL/S10ekCjaFOKWZE=";
+    hash = "sha256-DDAAfQOKPsbCfNoen3VZDGCDz23plnRZZLKGSNSynNg=";
   };
 
-  cargoHash = "sha256-wZpb/S0g3KccaPlve3YeVFA9d1BqrtAe7tE2qlisG+M=";
+  cargoHash = "sha256-zK1gLueNIo9KcABdn/nxMf5vjFHfaqRAG2MfTkYSVI4=";
 
   nativeBuildInputs = [
     asciidoctor

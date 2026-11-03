From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snphost: 0.8.0 -> 0.9.0
Date: Tue, 03 Nov 2026 09:46:35 +0000
Message-ID: <582611.patch.50f1f0460bd8@nixpkgs.nixlore.dev>
In-Reply-To: <582611@nixpkgs.nixlore.dev>
References: <582611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582611/commits/50f1f0460bd874afdb10470a857b0fa05eaf2606
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/sn/snphost/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index 8eb72fe77815..e960a2c36c2f 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snphost";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "virtee";
     repo = "snphost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DDAAfQOKPsbCfNoen3VZDGCDz23plnRZZLKGSNSynNg=";
+    hash = "sha256-OL6zmGO/sW/SAHs0ClAngd+EYN5OpdlrlZhEllAp4Og=";
   };
 
-  cargoHash = "sha256-zK1gLueNIo9KcABdn/nxMf5vjFHfaqRAG2MfTkYSVI4=";
+  cargoHash = "sha256-nM1szrM4aDrWedOtmpWNOorZ6AJIJeL/vXW6sKe3gNw=";
 
   nativeBuildInputs = [
     asciidoctor

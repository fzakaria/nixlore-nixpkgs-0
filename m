From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjxl: 0.12.0 -> 0.13.0
Date: Wed, 11 Nov 2026 14:22:56 +0000
Message-ID: <586745.patch.8f76a17c4c24@nixpkgs.nixlore.dev>
In-Reply-To: <586745@nixpkgs.nixlore.dev>
References: <586745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586745/commits/8f76a17c4c249db8553d043d18cb6d5c0c76469a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libjxl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libjxl/package.nix b/pkgs/by-name/li/libjxl/package.nix
index c0f412da3128..34ad966c8bc0 100644
--- a/pkgs/by-name/li/libjxl/package.nix
+++ b/pkgs/by-name/li/libjxl/package.nix
@@ -31,7 +31,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "libjxl";
-  version = "0.12.0";
+  version = "0.13.0";
 
   outputs = [
     "out"
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     owner = "libjxl";
     repo = "libjxl";
     tag = "v${version}";
-    hash = "sha256-rJyvJo1ZveE1pvMErK9ilFQA0NXkD2ka93L+1gXeqf8=";
+    hash = "sha256-fVT+HIAMpXnr12uNVI624SeD9oRhBTp+LPd6k30ZHwM=";
     # There are various submodules in `third_party/`.
     fetchSubmodules = true;
   };

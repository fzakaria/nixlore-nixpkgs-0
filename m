From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcm2niix: 1.0.20250506 -> 1.0.20260724
Date: Wed, 19 Aug 2026 12:03:06 +0000
Message-ID: <554269.patch.786d8234041f@nixpkgs.nixlore.dev>
In-Reply-To: <554269@nixpkgs.nixlore.dev>
References: <554269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554269/commits/786d8234041f486207c4b8019035b997e8352d64
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcm2niix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcm2niix/package.nix b/pkgs/by-name/dc/dcm2niix/package.nix
index d6174316fd2f..016bd59513aa 100644
--- a/pkgs/by-name/dc/dcm2niix/package.nix
+++ b/pkgs/by-name/dc/dcm2niix/package.nix
@@ -26,14 +26,14 @@ let
   };
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.0.20250506";
+  version = "1.0.20260724";
   pname = "dcm2niix";
 
   src = fetchFromGitHub {
     owner = "rordenlab";
     repo = "dcm2niix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KtUWrm3Nq3khDxpaQ4W57y+h/gPeEMwfzBv4XYkAhoA=";
+    hash = "sha256-vkExgIkyXFUMb37QIhy5FNynxXeIGl6WBbUBfw4nMvY=";
   };
 
   patches = lib.optionals withCloudflareZlib [

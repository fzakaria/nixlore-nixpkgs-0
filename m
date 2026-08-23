From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-autoconfig: fix version; use hash, structuredAttrs
Date: Sun, 23 Aug 2026 00:03:26 +0000
Message-ID: <555553.patch.f966dba6f486@nixpkgs.nixlore.dev>
In-Reply-To: <555553@nixpkgs.nixlore.dev>
References: <555553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555553/commits/f966dba6f48603ef7aee56b3ab6d2498fa0cec68
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-autoconfig/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-autoconfig/package.nix b/pkgs/by-name/go/go-autoconfig/package.nix
index 4805c6addbd4..2d67a923d648 100644
--- a/pkgs/by-name/go/go-autoconfig/package.nix
+++ b/pkgs/by-name/go/go-autoconfig/package.nix
@@ -6,13 +6,15 @@
 
 buildGoModule {
   pname = "go-autoconfig";
-  version = "unstable-2022-08-03";
+  version = "0.0.1-unstable-2022-08-03";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "savely-krasovsky";
     repo = "go-autoconfig";
     rev = "b1b182202da82cc881dccd715564853395d4f76a";
-    sha256 = "sha256-Rbg6Ghp5NdcLSLSIhwwFFMKmZPWsboDyHCG6ePqSSZA=";
+    hash = "sha256-Rbg6Ghp5NdcLSLSIhwwFFMKmZPWsboDyHCG6ePqSSZA=";
   };
 
   vendorHash = "sha256-pI2iucrt7XLLZNOz364kOEulXxPdvJp92OewqnkQEO4=";

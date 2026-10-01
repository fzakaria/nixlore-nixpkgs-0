From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmsquic: 2.6.1 -> 2.6.2
Date: Thu, 01 Oct 2026 00:47:40 +0000
Message-ID: <568830.patch.a230e894e205@nixpkgs.nixlore.dev>
In-Reply-To: <568830@nixpkgs.nixlore.dev>
References: <568830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568830/commits/a230e894e205b9c22679edc50509c26d69157414
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmsquic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
index 7edd25d3fd8a..aa7a22abd860 100644
--- a/pkgs/by-name/li/libmsquic/package.nix
+++ b/pkgs/by-name/li/libmsquic/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmsquic";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "msquic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hyyiFT3zMCzuSImsCIqiNxxOsIE51jA/OgsE2Xn7hrI=";
+    hash = "sha256-iWH90ZIPaKf2c6iyCbeE3fTZ5pXiIANDIzDkCKilSQk=";
     fetchSubmodules = true;
   };
 

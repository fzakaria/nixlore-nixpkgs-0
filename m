From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.6.25 -> 26.7.16
Date: Tue, 21 Jul 2026 16:22:35 +0000
Message-ID: <544273.patch.95a88f1c228d@nixpkgs.nixlore.dev>
In-Reply-To: <544273@nixpkgs.nixlore.dev>
References: <544273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544273/commits/95a88f1c228d56d3a9a25834b4ceccdc38d6e0d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index 43f5886217cf..fe126bfca81f 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.6.25";
+  version = "26.7.16";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iFaN3WB0CYdENXM4XLoi2RxCOG7kHmvfLRItvxCKYLA=";
+    hash = "sha256-3pQI/oMrcoKMrrBV/d5T17ksZByhOTDtH21c5V9IcXM=";
   };
 
   nativeBuildInputs = [

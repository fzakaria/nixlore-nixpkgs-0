From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxing-cpp: 3.1.1 -> 3.2.0-rc1
Date: Fri, 27 Nov 2026 00:36:10 +0000
Message-ID: <593923.patch.98b3decc736f@nixpkgs.nixlore.dev>
In-Reply-To: <593923@nixpkgs.nixlore.dev>
References: <593923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593923/commits/98b3decc736f5c71bc959d2b89b15d2e0194a8f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing-cpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 8a6b3e6b0a3e..327f17eb7fb4 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zxing-cpp";
-  version = "3.1.1";
+  version = "3.2.0-rc1";
 
   src = fetchFromGitHub {
     owner = "zxing-cpp";
     repo = "zxing-cpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dCqn2qYQGHY/nmwwkgd4uGoKp0YeQxWiHpS0Hhsm+UE=";
+    hash = "sha256-9vagLMDpcv8+D59N7UOK/SOcyxEkZ0aReB7hlh9dEPo=";
   };
 
   strictDeps = true;

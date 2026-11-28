From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict-ng: 26.11.0 -> 26.11.1
Date: Sat, 28 Nov 2026 19:19:30 +0000
Message-ID: <594679.patch.085e1833a395@nixpkgs.nixlore.dev>
In-Reply-To: <594679@nixpkgs.nixlore.dev>
References: <594679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594679/commits/085e1833a395f35c06fa68f088dcf9ee91aa088d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldendict-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goldendict-ng/package.nix b/pkgs/by-name/go/goldendict-ng/package.nix
index 3407b4663a9e..af9944aacb08 100644
--- a/pkgs/by-name/go/goldendict-ng/package.nix
+++ b/pkgs/by-name/go/goldendict-ng/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goldendict-ng";
-  version = "26.11.0";
+  version = "26.11.1";
 
   src = fetchFromGitHub {
     owner = "xiaoyifang";
     repo = "goldendict-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EbG/K43OKCceU4VmFnAvim3KYQ2V+h/6xu1Mfxs1RoI=";
+    hash = "sha256-HNunTajhr2WobMTJopEOVJ6L5B8+TWiMp+8468oMD4A=";
   };
 
   strictDeps = true;

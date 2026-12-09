From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goldendict-ng: 26.11.1 -> 26.11.2
Date: Wed, 09 Dec 2026 14:50:13 +0000
Message-ID: <599867.patch.360ef435d3c4@nixpkgs.nixlore.dev>
In-Reply-To: <599867@nixpkgs.nixlore.dev>
References: <599867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599867/commits/360ef435d3c4a29e6475d57b001f54e78d98812b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldendict-ng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goldendict-ng/package.nix b/pkgs/by-name/go/goldendict-ng/package.nix
index af9944aacb08..0534841cf57f 100644
--- a/pkgs/by-name/go/goldendict-ng/package.nix
+++ b/pkgs/by-name/go/goldendict-ng/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goldendict-ng";
-  version = "26.11.1";
+  version = "26.11.2";
 
   src = fetchFromGitHub {
     owner = "xiaoyifang";
     repo = "goldendict-ng";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HNunTajhr2WobMTJopEOVJ6L5B8+TWiMp+8468oMD4A=";
+    hash = "sha256-OjEe07jRKCKcCa0Q52Fpaw7HG9GvcNTBD2ZQgeW/yPE=";
   };
 
   strictDeps = true;

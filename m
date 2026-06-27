From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] honggfuzz: 2.6-unstable-2026-04-13 -> 2.6-unstable-2026-06-19
Date: Sat, 27 Jun 2026 12:23:23 +0000
Message-ID: <536017.patch.cf4848821b20@nixpkgs.nixlore.dev>
In-Reply-To: <536017@nixpkgs.nixlore.dev>
References: <536017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536017/commits/cf4848821b20290f48b39e3f5dffe98e2b3740cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honggfuzz/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/honggfuzz/package.nix b/pkgs/by-name/ho/honggfuzz/package.nix
index 72f7330a77a6..7de83d8baf72 100644
--- a/pkgs/by-name/ho/honggfuzz/package.nix
+++ b/pkgs/by-name/ho/honggfuzz/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "honggfuzz";
-  version = "2.6-unstable-2026-04-13";
+  version = "2.6-unstable-2026-06-19";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "honggfuzz";
-    rev = "48790f7b18f30ba4a95272ea290b720662ed56c9";
-    hash = "sha256-RHNOZF5ttqdh3daGGVRHkvL9g2aZFDGDmmW056ohI6w=";
+    rev = "cf8b66a4d09f4d4d786d96e3c46d9141fb4e98e2";
+    hash = "sha256-cu7VLQvdmgYIbWhAiZjG5wkO/b5+FoBmXp/SlYmykF0=";
   };
 
   postPatch = ''

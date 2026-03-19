From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf-matchers: 0.1.1 -> 0.1.2
Date: Thu, 19 Mar 2026 03:20:23 +0000
Message-ID: <501207.patch.f016b3a03e0d@nixpkgs.nixlore.dev>
In-Reply-To: <501207@nixpkgs.nixlore.dev>
References: <501207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501207/commits/f016b3a03e0de191e62c9842a8f05dccb2f0d0fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protobuf-matchers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protobuf-matchers/package.nix b/pkgs/by-name/pr/protobuf-matchers/package.nix
index c245607cee26..274b759a90bc 100644
--- a/pkgs/by-name/pr/protobuf-matchers/package.nix
+++ b/pkgs/by-name/pr/protobuf-matchers/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "protobuf-matchers";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "inazarenko";
     repo = "protobuf-matchers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aIEqmA4JwnGHY80Ehr9tgyxzhAk1nAdiVtPbsI0P0Aw=";
+    hash = "sha256-UROM6QeqgRWECnVSM3aNDhQXhWOm2X0MjzIORAOZ2ng=";
   };
 
   postPatch = ''

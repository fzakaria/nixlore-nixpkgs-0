From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurral: 3.0.1 -> 3.1.0
Date: Fri, 27 Nov 2026 18:34:30 +0000
Message-ID: <594303.patch.ac4616c421a2@nixpkgs.nixlore.dev>
In-Reply-To: <594303@nixpkgs.nixlore.dev>
References: <594303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594303/commits/ac4616c421a2b11663993e0d51717a77b505e686
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0859a026db51c1f3caacae60ca63fe7d2901de76)
---
 pkgs/by-name/au/aurral/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index 3d04b1186426..1a57cd736065 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "3.0.1";
+  version = "3.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4F/bwmTYB1qC68VPiXh3tjLQdNNVwftpy05i7B8poTE=";
+    hash = "sha256-rORCv0O9OvgfIC4qQeNZMaISu3ciiwecWNTYIQ0NFas=";
   };
 
   postPatch = relaxNodeVersion;

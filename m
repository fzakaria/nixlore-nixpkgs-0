From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syshud: 0-unstable-2025-11-06 -> 0-unstable-2025-12-06
Date: Sun, 07 Dec 2025 21:17:14 +0000
Message-ID: <468788.patch.f5e2b2806f79@nixpkgs.nixlore.dev>
In-Reply-To: <468788@nixpkgs.nixlore.dev>
References: <468788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468788/commits/f5e2b2806f79295def303b5d75fddd9eb606ae59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syshud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
index a1aede3c9f58..8a1a2ffaf210 100644
--- a/pkgs/by-name/sy/syshud/package.nix
+++ b/pkgs/by-name/sy/syshud/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "syshud";
-  version = "0-unstable-2025-11-06";
+  version = "0-unstable-2025-12-06";
 
   src = fetchFromGitHub {
     owner = "System64fumo";
     repo = "syshud";
-    rev = "523b7f812746123e814d09e687f64781b71ac303";
-    hash = "sha256-o4gKVsvOz09DazOTfEwNo4iOb8D++by3eAOko/1GMsI=";
+    rev = "f1e13091544e37ea276f219361348936bf4a272c";
+    hash = "sha256-6lVS6sjK16194uH9raPJwkOZIOjgYVfYU2DK2Ruio1c=";
   };
 
   postPatch = ''

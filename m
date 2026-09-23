From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hologram: 1.3 -> 1.4
Date: Wed, 23 Sep 2026 00:40:32 +0000
Message-ID: <566050.patch.23bb123d4d1f@nixpkgs.nixlore.dev>
In-Reply-To: <566050@nixpkgs.nixlore.dev>
References: <566050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566050/commits/23bb123d4d1f5ee1f27660a82aab921c6be924c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/hologram/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ho/hologram/package.nix b/pkgs/by-name/ho/hologram/package.nix
index 5738ddd438ca..1f6968de4357 100644
--- a/pkgs/by-name/ho/hologram/package.nix
+++ b/pkgs/by-name/ho/hologram/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "hologram";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "AdRoll";
     repo = "hologram";
     rev = finalAttrs.version;
-    hash = "sha256-b65mplfDuwk8lEfJLKBY7BF0yGRksxHjwbEW6A7moo4=";
+    hash = "sha256-YnGOlLL6+W0AmaPgu2l5ghGqQ2ow/9hbWRAhpxFkeNk=";
   };
 
   postPatch = ''

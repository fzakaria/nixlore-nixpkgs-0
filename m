From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-ite8291r3: 0-unstable-2025-06-27 -> 0-unstable-2026-07-31
Date: Wed, 05 Aug 2026 11:57:57 +0000
Message-ID: <549509.patch.a9e7518937e4@nixpkgs.nixlore.dev>
In-Reply-To: <549509@nixpkgs.nixlore.dev>
References: <549509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549509/commits/a9e7518937e4537281194e0cbac275932a53da8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-ite8291r3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-ite8291r3/default.nix b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
index 1c062bd8a6d6..69ce61bd3790 100644
--- a/pkgs/os-specific/linux/hid-ite8291r3/default.nix
+++ b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hid-ite8291r3";
-  version = "0-unstable-2025-06-27";
+  version = "0-unstable-2026-07-31";
 
   src = fetchFromGitHub {
     owner = "pobrn";
     repo = "hid-ite8291r3";
-    rev = "961702de7d80609a2a21567e44dd2fe860b96c87";
-    hash = "sha256-egFX+Dm3KSEVAP/YIy1/KUypBHClZW8o49ua47o64N8=";
+    rev = "1e1f01b5d8d0e45d70275a0dc29369002c39eb39";
+    hash = "sha256-EyBZ1qhg7ebVdkHtQD6iBQpRjPJbJLYxjfECx1EffK0=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

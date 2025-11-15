From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.hid-ite8291r3: unstable-2022-06-01 -> 0-unstable-2025-06-27
Date: Sat, 15 Nov 2025 12:57:48 +0000
Message-ID: <461910.patch.348b5d10d551@nixpkgs.nixlore.dev>
In-Reply-To: <461910@nixpkgs.nixlore.dev>
References: <461910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461910/commits/348b5d10d551dbef611ac7873dd6ad00065d4cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/hid-ite8291r3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-ite8291r3/default.nix b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
index 478f79fa4b94..ebb6dad72708 100644
--- a/pkgs/os-specific/linux/hid-ite8291r3/default.nix
+++ b/pkgs/os-specific/linux/hid-ite8291r3/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hid-ite8291r3";
-  version = "unstable-2022-06-01";
+  version = "0-unstable-2025-06-27";
 
   src = fetchFromGitHub {
     owner = "pobrn";
     repo = "hid-ite8291r3";
-    rev = "48e04cb96517f8574225ebabb286775feb942ef5";
-    hash = "sha256-/69vvVbAVULDW8rwDYSj5706vrqJ6t4s/T6s3vmG9wk=";
+    rev = "961702de7d80609a2a21567e44dd2fe860b96c87";
+    hash = "sha256-egFX+Dm3KSEVAP/YIy1/KUypBHClZW8o49ua47o64N8=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

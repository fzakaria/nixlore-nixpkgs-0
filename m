From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyphen: 2.8.9 -> 2.8.10
Date: Wed, 28 Oct 2026 17:15:54 +0000
Message-ID: <580142.patch.940b169e2a41@nixpkgs.nixlore.dev>
In-Reply-To: <580142@nixpkgs.nixlore.dev>
References: <580142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580142/commits/940b169e2a4125d392042f46182d632bdfdddf4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hyphen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/hyphen/default.nix b/pkgs/development/libraries/hyphen/default.nix
index 1be6ebb50247..078725ddfd7d 100644
--- a/pkgs/development/libraries/hyphen/default.nix
+++ b/pkgs/development/libraries/hyphen/default.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hyphen";
-  version = "2.8.9";
+  version = "2.8.10";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hunspell";
     repo = "hyphen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F7PJQjEiE5t5i1gi5B8wzrwAJQl8FWzopRA8uDsaZBc=";
+    hash = "sha256-WHxAgxvgLkzHQHwTx/ExUupZ4iIt61v+a3GNeut7gEE=";
   };
 
   enableParallelBuilding = true;

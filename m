From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nabi: 1.0.1 -> 1.0.2
Date: Mon, 04 May 2026 13:40:15 +0000
Message-ID: <516514.patch.0b5db7bae33b@nixpkgs.nixlore.dev>
In-Reply-To: <516514@nixpkgs.nixlore.dev>
References: <516514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516514/commits/0b5db7bae33bdcda9d4c02df15c4e4073714c288
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nabi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nabi/package.nix b/pkgs/by-name/na/nabi/package.nix
index 75ffefd7619e..4b3c4595c879 100644
--- a/pkgs/by-name/na/nabi/package.nix
+++ b/pkgs/by-name/na/nabi/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nabi";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "libhangul";
     repo = "nabi";
     tag = "nabi-${finalAttrs.version}";
-    hash = "sha256-C6K8sXVCGf45VZtGSCB5emFzZPV21kG9JxAwBHRiFsY=";
+    hash = "sha256-U3W8G7cJ+lIqso6gSixmenX1cWnKuJO6dumUz4SUWi0=";
   };
 
   nativeBuildInputs = [

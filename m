From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oqs-provider: 0.10.0 -> 0.11.0
Date: Wed, 28 Jan 2026 12:16:37 +0000
Message-ID: <484710.patch.78b46771af2b@nixpkgs.nixlore.dev>
In-Reply-To: <484710@nixpkgs.nixlore.dev>
References: <484710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484710/commits/78b46771af2b9151ba56877bc0ea5760bd19061d
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
index 9ac36e32768e..c6d8a7bfad8f 100644
--- a/pkgs/by-name/oq/oqs-provider/package.nix
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -8,14 +8,14 @@
   nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "oqs-provider";
-  version = "0.10.0";
+  pname = "oqs-provider";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "open-quantum-safe";
     repo = "oqs-provider";
-    rev = finalAttrs.version;
-    hash = "sha256-/FdVcFNrRWJmEmO1B+LybL+MH4N7LdwvHaOpQi6vCTU=";
+    tag = finalAttrs.version;
+    hash = "sha256-7nPYnlq6/GokWceHk1ZcnZo9A1z6LMtLBGM61zHvcyY=";
   };
 
   nativeBuildInputs = [

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tintin: 2.02.60 -> 2.02.61
Date: Thu, 05 Feb 2026 17:22:00 +0000
Message-ID: <487357.patch.816b99b4a03c@nixpkgs.nixlore.dev>
In-Reply-To: <487357@nixpkgs.nixlore.dev>
References: <487357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487357/commits/816b99b4a03c446d29bf75825730f168d3be1b6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tintin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tintin/package.nix b/pkgs/by-name/ti/tintin/package.nix
index 19b84aeec482..9716e358f15d 100644
--- a/pkgs/by-name/ti/tintin/package.nix
+++ b/pkgs/by-name/ti/tintin/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tintin";
-  version = "2.02.60";
+  version = "2.02.61";
 
   src = fetchFromGitHub {
     owner = "scandum";
     repo = "tintin";
     rev = finalAttrs.version;
-    hash = "sha256-2pkQv3Tf0cT0P7x1eiQYYlDYr9kA5F4DQxb8muJFX6Y=";
+    hash = "sha256-U6i9Xf5nHeCFtGvqNBK3ndCYYKJaBbceOdhqzos62fo=";
   };
 
   buildInputs = [

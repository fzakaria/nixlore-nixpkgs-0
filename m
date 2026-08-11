From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3beans: 0-unstable-2026-06-17 -> 0-unstable-2026-08-05
Date: Tue, 11 Aug 2026 00:51:41 +0000
Message-ID: <551320.patch.6ee1ff1813a3@nixpkgs.nixlore.dev>
In-Reply-To: <551320@nixpkgs.nixlore.dev>
References: <551320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551320/commits/6ee1ff1813a3f9a227940648c9178050e0f16aa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3beans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
index 79d18886b412..86ec7fb759b7 100644
--- a/pkgs/by-name/_3/_3beans/package.nix
+++ b/pkgs/by-name/_3/_3beans/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "3beans";
-  version = "0-unstable-2026-06-17";
+  version = "0-unstable-2026-08-05";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Hydr8gon";
     repo = "3Beans";
-    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
-    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
+    rev = "c5ce9ee29635ba229ba40a534842cf6675533bb1";
+    hash = "sha256-d+vAfNAPOqV0/9RAca25TIRjHWUYH3gM99AgAPLmpo0=";
   };
 
   nativeBuildInputs = [

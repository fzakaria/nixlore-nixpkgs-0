From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayidle: 1.9.0 -> 1.9.1
Date: Sun, 25 Oct 2026 13:28:54 +0000
Message-ID: <578799.patch.b80326bad2f3@nixpkgs.nixlore.dev>
In-Reply-To: <578799@nixpkgs.nixlore.dev>
References: <578799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578799/commits/b80326bad2f33c4de15b357f4789df479a515351
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayidle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index 735398a16c66..e4ce287df8ae 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swayidle";
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "swaywm";
     repo = "swayidle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fxDwRfAXb9D6epLlyWnXpy9g8V3ovJRpQ/f3M4jxY/s=";
+    hash = "sha256-BkMFQp5SCyPu7kF/4iZUr+YKG/ROFJ3dpn5oLZJdNgQ=";
   };
 
   __structuredAttrs = true;

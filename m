From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inotify-tools: 4.26.270 -> 4.26.287
Date: Wed, 18 Nov 2026 11:52:23 +0000
Message-ID: <589897.patch.1e1f101fe5f7@nixpkgs.nixlore.dev>
In-Reply-To: <589897@nixpkgs.nixlore.dev>
References: <589897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589897/commits/1e1f101fe5f73371af84425db1a368ac91a61f9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inotify-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 35b3e3f2ee52..61c5ea2a1744 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inotify-tools";
-  version = "4.26.270";
+  version = "4.26.287";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    hash = "sha256-89EMtoJgfL7mzTXs5G5u5dZ4wrFK3MyIQaI9gI8eUgU=";
+    hash = "sha256-nO5dDURftIWpvdE6XCLwCI3gKL+lY/x/efOyGRLmYgE=";
   };
 
   cargoHash = "sha256-KPbnEx2QmHBHMpwrT6MJkjfKldWqEEfiLDiHlbiGMD4=";

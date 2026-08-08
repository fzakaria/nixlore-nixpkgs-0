From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sh4d0wup: 0.11.0 -> 0.11.1
Date: Sat, 08 Aug 2026 17:53:07 +0000
Message-ID: <550540.patch.ee5b4b055a62@nixpkgs.nixlore.dev>
In-Reply-To: <550540@nixpkgs.nixlore.dev>
References: <550540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550540/commits/ee5b4b055a6272ebb44e7c9f8381de1ae3a63976
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sh4d0wup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
index 946a02278729..3911592bfc12 100644
--- a/pkgs/by-name/sh/sh4d0wup/package.nix
+++ b/pkgs/by-name/sh/sh4d0wup/package.nix
@@ -20,16 +20,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sh4d0wup";
-  version = "0.11.0";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "kpcyrd";
     repo = "sh4d0wup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gzkh+JYwuYvdNljB6agEVd7WxqJ5lI3sseY3BlkLmXs=";
+    hash = "sha256-r3ACagjyCWNNQAoDLhUAk2lybIU2TXvNHii7r0g2DrI=";
   };
 
-  cargoHash = "sha256-FjRlKlOX78QClzhhFhkZuaOLA6XpFziSghJltlRPt20=";
+  cargoHash = "sha256-ELFiW3OKI/FrTl9jMxzSUbXVV2KLfQdQ1dZc0KdNxEo=";
 
   nativeBuildInputs = [
     makeWrapper

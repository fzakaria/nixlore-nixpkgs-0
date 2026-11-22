From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bettercap: 2.41.7 -> 2.42.0
Date: Sun, 22 Nov 2026 00:46:27 +0000
Message-ID: <591534.patch.d29e9129b477@nixpkgs.nixlore.dev>
In-Reply-To: <591534@nixpkgs.nixlore.dev>
References: <591534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591534/commits/d29e9129b477b1fb53590a3d7216d706171a4c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bettercap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bettercap/package.nix b/pkgs/by-name/be/bettercap/package.nix
index 6ad97c667e99..868c0a0d4cd0 100644
--- a/pkgs/by-name/be/bettercap/package.nix
+++ b/pkgs/by-name/be/bettercap/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "bettercap";
-  version = "2.41.7";
+  version = "2.42.0";
 
   src = fetchFromGitHub {
     owner = "bettercap";
     repo = "bettercap";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-oiJPZW0ywrRlKq9kfKilCxbq9WN5VhhY2T/5iDe78RM=";
+    sha256 = "sha256-oNPa+QThiQ5vJwUa9pCQUYS/uYAwRzEmIgtfOTWToPs=";
   };
 
-  vendorHash = "sha256-ssNGy40KMJ9P33uEGyYOer92QRS2T6DQlKaf/3XMFwQ=";
+  vendorHash = "sha256-LVl105ItFXVLXdGLGtO3LaYl9mrMbIHd515Huv7gGHs=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [

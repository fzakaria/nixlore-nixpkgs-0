From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solanum: 0-unstable-2026-02-12 -> 0-unstable-2026-03-22
Date: Wed, 25 Mar 2026 10:19:12 +0000
Message-ID: <503313.patch.535a4a6a8d6a@nixpkgs.nixlore.dev>
In-Reply-To: <503313@nixpkgs.nixlore.dev>
References: <503313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503313/commits/535a4a6a8d6ab503b1b829402dfb1e1ab4740f76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 1b20e63e7ee0..e470fad49db8 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation {
   pname = "solanum";
-  version = "0-unstable-2026-02-12";
+  version = "0-unstable-2026-03-22";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "59e35e3f5e0943729f2b55f860416b63c4a0e73f";
-    hash = "sha256-sK0cbVP8IcPhSfBgO70Y7gXYaar6Ua7OZM1HzU0rk9Y=";
+    rev = "6ac4d0e24e4b872b9f30adc743cf743e964d75d1";
+    hash = "sha256-5pW3QkSkmLoRrW/WjsDm4zCJLjwG0KVBKWbQe/iIgnM=";
   };
 
   patches = [

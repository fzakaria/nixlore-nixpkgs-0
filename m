From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: 0.0.19-alpha -> 0.0.26-alpha
Date: Sun, 24 May 2026 14:21:45 +0000
Message-ID: <523626.patch.d345fce5e1d9@nixpkgs.nixlore.dev>
In-Reply-To: <523626@nixpkgs.nixlore.dev>
References: <523626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523626/commits/d345fce5e1d9ef17ef35391ae73be2ab160c11ac
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index f089ea9b23b8..e65514e26170 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -32,11 +32,11 @@
 
 stdenv.mkDerivation rec {
   pname = "osmium";
-  version = "0.0.19-alpha";
+  version = "0.0.26-alpha";
 
   src = fetchurl {
     url = "https://updater.osmium.chat/Osmium-${version}-x64.tar.gz";
-    hash = "sha256-Qwh6K2QlJJapqR0BkaA0LvwLEsqktnLzOnyJg+7sMFo=";
+    hash = "sha256-6hsXZ9ykM7x4RNqixolK3/C9K0OBjMuUNIWYjjj8uCs=";
   };
 
   nativeBuildInputs = [

From: "twoneis" <git@chpu.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmium: 0.0.16 -> 0.0.19
Date: Thu, 09 Apr 2026 20:44:35 +0000
Message-ID: <508426.patch.feaf713164f0@nixpkgs.nixlore.dev>
In-Reply-To: <508426@nixpkgs.nixlore.dev>
References: <508426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508426/commits/feaf713164f029df8876289eb4b66d3bd063ca18
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmium/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
index e81a1e258de1..717ce1d49f33 100644
--- a/pkgs/by-name/os/osmium/package.nix
+++ b/pkgs/by-name/os/osmium/package.nix
@@ -26,11 +26,11 @@
 
 stdenv.mkDerivation rec {
   pname = "osmium";
-  version = "0.0.16";
+  version = "0.0.19";
 
   src = fetchurl {
     url = "https://updater.osmium.chat/Osmium-${version}-alpha-x64.tar.gz";
-    hash = "sha256-dMOyZ9oPVnLt6MHeQwsMJ03wgvaKzalynwAL/PRfI28=";
+    hash = "sha256-Qwh6K2QlJJapqR0BkaA0LvwLEsqktnLzOnyJg+7sMFo=";
   };
 
   nativeBuildInputs = [

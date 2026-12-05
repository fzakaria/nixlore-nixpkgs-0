From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-loop: 0.35.4-beta -> 0.36.1-beta
Date: Sat, 05 Dec 2026 02:27:44 +0000
Message-ID: <597764.patch.3c36f523480c@nixpkgs.nixlore.dev>
In-Reply-To: <597764@nixpkgs.nixlore.dev>
References: <597764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597764/commits/3c36f523480cf240b8711e814ad0c2215c435209
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-loop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lightning-loop/package.nix b/pkgs/by-name/li/lightning-loop/package.nix
index 765932f7d312..0b2932511b39 100644
--- a/pkgs/by-name/li/lightning-loop/package.nix
+++ b/pkgs/by-name/li/lightning-loop/package.nix
@@ -7,16 +7,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "lightning-loop";
-  version = "0.35.4-beta";
+  version = "0.36.1-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "loop";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cin+0XGYkQxqXKn+vDb6SNz2NWs3MSuOPZz8oXN7uqw=";
+    hash = "sha256-3IuwgpHgq9uHca+/Zc97tELMKoBNGqxHXPAhqSdy+5k=";
   };
 
-  vendorHash = "sha256-22jb50m0DDaXFkUSrbx+mv6SCAm3BWSp4/xhX0B57CM=";
+  vendorHash = "sha256-sS2DbSIRytwfJG8jfmYsWiySSPdlbUSkKT3AOdOVYp4=";
 
   subPackages = [
     "cmd/loop"

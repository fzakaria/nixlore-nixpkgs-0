From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nickel: 1.17.0 -> 1.18.0
Date: Sun, 20 Sep 2026 13:19:17 +0000
Message-ID: <565235.patch.b4a8fdc54956@nixpkgs.nixlore.dev>
In-Reply-To: <565235@nixpkgs.nixlore.dev>
References: <565235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565235/commits/b4a8fdc549567ec231797f4926586ab2ea23da27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nickel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nickel/package.nix b/pkgs/by-name/ni/nickel/package.nix
index e0f52def68a3..55da0657f76d 100644
--- a/pkgs/by-name/ni/nickel/package.nix
+++ b/pkgs/by-name/ni/nickel/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nickel";
-  version = "1.17.0";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "nickel-lang";
     repo = "nickel";
     tag = finalAttrs.version;
-    hash = "sha256-D+OI00Ouwm0v65igIYSCGPXKCl6/SZsOyz1wFM1VAF4=";
+    hash = "sha256-9os/QtFNL8zobOmg5V09Op8/P43YS6qpQh1qcHqXbgE=";
   };
 
-  cargoHash = "sha256-hIeTHajL+h6xhuje8TmfgkkM9R+tGwYFzlnSwaN3nK8=";
+  cargoHash = "sha256-0zrxOPWKP0Yz0og9UZtiiyNJtB4mwIKz1fi++wwm7oE=";
 
   cargoBuildFlags = [
     "--package"

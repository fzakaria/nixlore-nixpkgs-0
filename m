From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] read-it-later: 0.6.1 -> 0.6.2
Date: Mon, 17 Nov 2025 06:56:17 +0000
Message-ID: <462496.patch.bb0a82ba1c61@nixpkgs.nixlore.dev>
In-Reply-To: <462496@nixpkgs.nixlore.dev>
References: <462496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462496/commits/bb0a82ba1c613ec26a55ae2418b8caae62639256
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.gnome.org/World/read-it-later/-/compare/0.6.1...0.6.2

Changelog: https://gitlab.gnome.org/World/read-it-later/-/releases/0.6.2
---
 pkgs/by-name/re/read-it-later/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/read-it-later/package.nix b/pkgs/by-name/re/read-it-later/package.nix
index ae4a0a77b032..2be4f0e84e84 100644
--- a/pkgs/by-name/re/read-it-later/package.nix
+++ b/pkgs/by-name/re/read-it-later/package.nix
@@ -20,19 +20,19 @@
 
 stdenv.mkDerivation rec {
   pname = "read-it-later";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "read-it-later";
     tag = version;
-    hash = "sha256-ia65XGJonf/327o7L/862tOh04DOM2oXbKq86cCaVp4=";
+    hash = "sha256-dXDpZ5CXR/+lJUpQ1EpGgzYC6WKE4Y6CKytvCPrsMNk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-mn3Jl5XEHYbCCFjLd8TBqtZKEdevH95IWKdgHwAtXk0=";
+    hash = "sha256-zC9rb+yUWKozTTc3aBOnpTkhqykhQYemnzPtjjKnOdQ=";
   };
 
   nativeBuildInputs = [

From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mago: 0.26.1 -> 1.0.0-beta.14
Date: Mon, 15 Sep 2025 09:05:41 +0000
Message-ID: <443102.patch.3fa4584a965b@nixpkgs.nixlore.dev>
In-Reply-To: <443102@nixpkgs.nixlore.dev>
References: <443102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443102/commits/3fa4584a965bc364e7e1badf10bdc8394a706c91
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mago/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index a90e4f75dc56..315685e76a36 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "0.26.1";
+  version = "1.0.0-beta.14";
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
-    hash = "sha256-9WrSHjs1EdDqTXuB0HbIzQCQWp4okkdy3jTVl4J2wUg=";
     tag = finalAttrs.version;
+    hash = "sha256-UKoq4RkFcLS47DZHPY/MhrRuLQoWYLoOzO2BeeJZoQw=";
   };
 
-  cargoHash = "sha256-7/kbuWcy1IwAL7m87WPgyhwPidLL9K65u6ybpj0Ryl0=";
+  cargoHash = "sha256-/THZFU3lJbgJGA4lxWt6fyiHqIgQ539vj57iKoQfXZo=";
 
   env = {
     # Get openssl-sys to use pkg-config

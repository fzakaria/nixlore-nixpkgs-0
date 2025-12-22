From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-iodine: 1.2.0-unstable-2025-10-11 -> 1.2.0-unstable-2025-12-22
Date: Mon, 22 Dec 2025 15:15:40 +0000
Message-ID: <473317.patch.52a21a9de6e5@nixpkgs.nixlore.dev>
In-Reply-To: <473317@nixpkgs.nixlore.dev>
References: <473317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473317/commits/52a21a9de6e5f085ed9375c526a82b6a86627f68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager-iodine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager-iodine/package.nix b/pkgs/by-name/ne/networkmanager-iodine/package.nix
index a4cd0d76a2b0..0dafad3b66af 100644
--- a/pkgs/by-name/ne/networkmanager-iodine/package.nix
+++ b/pkgs/by-name/ne/networkmanager-iodine/package.nix
@@ -18,14 +18,14 @@
 
 stdenv.mkDerivation {
   pname = "NetworkManager-iodine${lib.optionalString withGnome "-gnome"}";
-  version = "1.2.0-unstable-2025-10-11";
+  version = "1.2.0-unstable-2025-12-22";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "network-manager-iodine";
-    rev = "ad266003aa74ddba1d22259b213a7f9c996e1cd4";
-    sha256 = "OoJRkU4POW9RajwW05xYPlkodXqytq89GTbJuoLxebY=";
+    rev = "c329a1fc2be59a6094ef7f7b1fe5fd92f73947a4";
+    sha256 = "mE7Hzvh3mZKwcVPeVlB8jWcTRp3sDLe0zr0l6kaUEo8=";
   };
 
   patches = [

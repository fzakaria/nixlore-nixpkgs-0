From: "Sir0ne" <vivian@hausofwong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fcitx5-ilo-sitelen: enable strictDeps
Date: Wed, 10 Jun 2026 09:34:19 +0000
Message-ID: <530279.patch.ac1dc2eb5ac2@nixpkgs.nixlore.dev>
In-Reply-To: <530279@nixpkgs.nixlore.dev>
References: <530279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530279/commits/ac1dc2eb5ac2b93db62ada5828338097e2bce6af
X-GitHub-Login: Sir0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
index 232234f050aa..10b0788d2789 100644
--- a/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
+++ b/pkgs/by-name/fc/fcitx5-ilo-sitelen/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation {
   buildInputs = [
     fcitx5
   ];
+  
+  strictDeps = true;
 
   meta = {
     description = "Input method for Sitelen Pona";

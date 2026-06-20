From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-chewing: 5.1.11 -> 5.1.12
Date: Sat, 20 Jun 2026 12:49:13 +0000
Message-ID: <533612.patch.0d75001e316b@nixpkgs.nixlore.dev>
In-Reply-To: <533612@nixpkgs.nixlore.dev>
References: <533612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533612/commits/0d75001e316b61120196dd371a4adf7680a20f64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-chewing/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-chewing/package.nix b/pkgs/by-name/fc/fcitx5-chewing/package.nix
index f1f53547f01e..613fd355c34b 100644
--- a/pkgs/by-name/fc/fcitx5-chewing/package.nix
+++ b/pkgs/by-name/fc/fcitx5-chewing/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "fcitx5-chewing";
-  version = "5.1.11";
+  version = "5.1.12";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = pname;
     rev = version;
-    hash = "sha256-zOaXQUIW9+kOae2hajtnKLNmtlhZLuFAb+nts9gmivQ=";
+    hash = "sha256-WBCaknT1woPRmnxQP8WhJUodM5jTXYg3QP6trFw37gg=";
   };
 
   nativeBuildInputs = [

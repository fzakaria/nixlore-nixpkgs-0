From: "Elias Chokeir" <112160364+ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/applications/networking/ipfs-desktop/default.nix
Date: Tue, 21 Oct 2025 05:50:16 +0000
Message-ID: <454096.patch.3c9db8fb01b9@nixpkgs.nixlore.dev>
In-Reply-To: <454096@nixpkgs.nixlore.dev>
References: <454096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096/commits/3c9db8fb01b9abb9bfc8ffe9aad58a347e63301b
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/applications/networking/ipfs-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs-desktop/default.nix b/pkgs/applications/networking/ipfs-desktop/default.nix
index 85e8a4a322be..abfec2dbd2c4 100644
--- a/pkgs/applications/networking/ipfs-desktop/default.nix
+++ b/pkgs/applications/networking/ipfs-desktop/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Desktop application for IPFS";
     homepage = "https://github.com/ipfs/ipfs-desktop";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     maintainers = with maintainers; [ ltpie123 ];
     platforms = platforms.linux;
     mainProgram = "ipfs-desktop";

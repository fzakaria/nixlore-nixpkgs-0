From: "Elias Chokeir" <112160364+ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Update pkgs/applications/networking/ipfs-desktop/default.nix
Date: Tue, 21 Oct 2025 05:50:15 +0000
Message-ID: <454096.patch.ee6eb6500c50@nixpkgs.nixlore.dev>
In-Reply-To: <454096@nixpkgs.nixlore.dev>
References: <454096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096/commits/ee6eb6500c50d3df9f4a8859ce8221a00533272d
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/applications/networking/ipfs-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs-desktop/default.nix b/pkgs/applications/networking/ipfs-desktop/default.nix
index 429512be17fe..85e8a4a322be 100644
--- a/pkgs/applications/networking/ipfs-desktop/default.nix
+++ b/pkgs/applications/networking/ipfs-desktop/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/ipfs/ipfs-desktop/releases/download/v${version}/ipfs-desktop-${version}-linux-x64.tar.xz";
-    sha256 = "6ff6535010c744c8e17c66bf40f5a3fa043cf6ed5a5fc5463868cebcdaba6a1f";
+    hash = "";
   };
 
   nativeBuildInputs = [

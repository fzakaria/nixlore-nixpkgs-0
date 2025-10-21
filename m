From: "Elias Chokeir" <112160364+ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Update pkgs/applications/networking/ipfs-desktop/default.nix
Date: Tue, 21 Oct 2025 05:50:14 +0000
Message-ID: <454096.patch.54d4d91c7840@nixpkgs.nixlore.dev>
In-Reply-To: <454096@nixpkgs.nixlore.dev>
References: <454096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096/commits/54d4d91c7840109e6fceec7f9f5084a8ea25f890
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/applications/networking/ipfs-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/ipfs-desktop/default.nix b/pkgs/applications/networking/ipfs-desktop/default.nix
index 324ac1b01fa8..429512be17fe 100644
--- a/pkgs/applications/networking/ipfs-desktop/default.nix
+++ b/pkgs/applications/networking/ipfs-desktop/default.nix
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs})
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Desktop application for IPFS";
     homepage = "https://github.com/ipfs/ipfs-desktop";
     license = licenses.mit;

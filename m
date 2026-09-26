From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] libxc: fix homepage
Date: Sat, 26 Sep 2026 10:26:31 +0000
Message-ID: <567139.patch.b3d07af51326@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/b3d07af513265544c89d20b0019564ddf5d5156d
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxc/package.nix b/pkgs/by-name/li/libxc/package.nix
index 4a70bc0610c3..68804d5519d3 100644
--- a/pkgs/by-name/li/libxc/package.nix
+++ b/pkgs/by-name/li/libxc/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Library of exchange-correlation functionals for density-functional theory";
     mainProgram = "xc-info";
-    homepage = "https://www.tddft.org/programs/Libxc/";
+    homepage = "https://libxc.gitlab.io";
     license = lib.licenses.mpl20;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ markuskowa ];

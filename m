From: "Chris Dombroski" <cdombroski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cifs-utils: add cdombroski as maintainer
Date: Tue, 10 Nov 2026 18:00:12 +0000
Message-ID: <586298.patch.0dd5ae36a35c@nixpkgs.nixlore.dev>
In-Reply-To: <586298@nixpkgs.nixlore.dev>
References: <586298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586298/commits/0dd5ae36a35c7cb957f5b17a271e6abf67cc47bb
X-GitHub-Login: cdombroski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cifs-utils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ci/cifs-utils/package.nix b/pkgs/by-name/ci/cifs-utils/package.nix
index 00ceda07056b..a2556dcaa7d1 100644
--- a/pkgs/by-name/ci/cifs-utils/package.nix
+++ b/pkgs/by-name/ci/cifs-utils/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://wiki.samba.org/index.php/LinuxCIFS_utils";
+    maintainers = with lib.maintainers; [ cdombroski ];
     description = "Tools for managing Linux CIFS client filesystems";
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl3;

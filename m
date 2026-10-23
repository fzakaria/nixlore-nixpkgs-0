From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacenavd: 1.3.1 -> 1.4
Date: Fri, 23 Oct 2026 07:33:24 +0000
Message-ID: <577698.patch.625b8ba71021@nixpkgs.nixlore.dev>
In-Reply-To: <577698@nixpkgs.nixlore.dev>
References: <577698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577698/commits/625b8ba710215ca327e4ba8909bdb8fd04462b3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacenavd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spacenavd/package.nix b/pkgs/by-name/sp/spacenavd/package.nix
index 54da61707864..ccf43af96a06 100644
--- a/pkgs/by-name/sp/spacenavd/package.nix
+++ b/pkgs/by-name/sp/spacenavd/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "spacenavd";
-  version = "1.3.1";
+  version = "1.4";
 
   src = fetchFromGitHub {
     owner = "FreeSpacenav";
     repo = "spacenavd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O6gkd+9iW6X8eMN99Ajz9Z0tqZBtbVEYDb67yI1b/Bk=";
+    hash = "sha256-nqfu5Byd9ObPym3fjKdeAsAYqjN++33mX30onKhvOk0=";
   };
 
   buildInputs = [

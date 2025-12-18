From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strobealign: 0.16.1 -> 0.17.0
Date: Thu, 18 Dec 2025 15:42:06 +0000
Message-ID: <472083.patch.d97ed73d0af8@nixpkgs.nixlore.dev>
In-Reply-To: <472083@nixpkgs.nixlore.dev>
References: <472083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472083/commits/d97ed73d0af87b8dadd5a8df1c59ee1acb92f44d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strobealign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/strobealign/package.nix b/pkgs/by-name/st/strobealign/package.nix
index 0dd0a976f512..239bb1c04974 100644
--- a/pkgs/by-name/st/strobealign/package.nix
+++ b/pkgs/by-name/st/strobealign/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (self: {
   pname = "strobealign";
-  version = "0.16.1";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "ksahlin";
     repo = "strobealign";
     tag = "v${self.version}";
-    hash = "sha256-RZxIT6iwanRuPk2sWv/QRkUaPMdterOKCo30FPZHC8o=";
+    hash = "sha256-ah21ptyfZbgdJrtCCftYhGh1hfcJ9JpXNsXUp8pZDJw=";
   };
 
   nativeBuildInputs = [

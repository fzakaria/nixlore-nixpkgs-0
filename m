From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jami: fix build
Date: Tue, 18 Nov 2025 13:05:36 +0000
Message-ID: <462889.patch.d37882f2a0a9@nixpkgs.nixlore.dev>
In-Reply-To: <462889@nixpkgs.nixlore.dev>
References: <462889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462889/commits/d37882f2a0a9d4422aa32911dc128c05d67817a7
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jami/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jami/package.nix b/pkgs/by-name/ja/jami/package.nix
index 2fd4a30ecaf5..e48cc2f146cf 100644
--- a/pkgs/by-name/ja/jami/package.nix
+++ b/pkgs/by-name/ja/jami/package.nix
@@ -127,14 +127,14 @@ stdenv.mkDerivation rec {
 
   dhtnet = stdenv.mkDerivation {
     pname = "dhtnet";
-    version = "unstable-2025-09-15";
+    version = "unstable-2025-11-10";
 
     src = fetchFromGitLab {
       domain = "git.jami.net";
       owner = "savoirfairelinux";
       repo = "dhtnet";
-      rev = "7861b4620b4cec5fa34c5d1bb2b304912730f638";
-      hash = "sha256-nhGB4u12Ubmc7lLVOAwycRsP+cWzn4A9bYH0+sSBQTg=";
+      rev = "03c6ce608daf906fc98b82f114b61ebfdeae5dc6";
+      hash = "sha256-VTciKJ1IYtQopdV/TpnuB3T2tipcQjjKDlh2cKGDtRQ=";
     };
 
     postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdx-license-list-data: 3.28.0 -> 3.29.0
Date: Wed, 16 Sep 2026 19:33:44 +0000
Message-ID: <564002.patch.528601cf9fe9@nixpkgs.nixlore.dev>
In-Reply-To: <564002@nixpkgs.nixlore.dev>
References: <564002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564002/commits/528601cf9fe9ff72383ea89ea05ebabca61167e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdx-license-list-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spdx-license-list-data/package.nix b/pkgs/by-name/sp/spdx-license-list-data/package.nix
index 44a713ba1c62..d7ec84408603 100644
--- a/pkgs/by-name/sp/spdx-license-list-data/package.nix
+++ b/pkgs/by-name/sp/spdx-license-list-data/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spdx-license-list-data";
-  version = "3.28.0";
+  version = "3.29.0";
 
   src = fetchFromGitHub {
     owner = "spdx";
     repo = "license-list-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FbeeEBAg9ih6DkAsXdU6ruZwkC7A2u2zYBvblpl54q0=";
+    hash = "sha256-HFwaQ6iCK/h8fLPKV0dwPJJnqNiE1Cb5lqjflCbLVeU=";
   };
 
   outputs = [ "out" ] ++ _types;

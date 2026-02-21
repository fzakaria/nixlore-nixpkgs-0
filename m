From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdx-license-list-data: 3.27.0 -> 3.28.0
Date: Sat, 21 Feb 2026 03:17:25 +0000
Message-ID: <492657.patch.efae3651226a@nixpkgs.nixlore.dev>
In-Reply-To: <492657@nixpkgs.nixlore.dev>
References: <492657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492657/commits/efae3651226aa8964d5da5915ef9ca4859a2296c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spdx-license-list-data/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spdx-license-list-data/package.nix b/pkgs/by-name/sp/spdx-license-list-data/package.nix
index de5505415de6..b625a21f4c05 100644
--- a/pkgs/by-name/sp/spdx-license-list-data/package.nix
+++ b/pkgs/by-name/sp/spdx-license-list-data/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spdx-license-list-data";
-  version = "3.27.0";
+  version = "3.28.0";
 
   src = fetchFromGitHub {
     owner = "spdx";
     repo = "license-list-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TRrsxk+gtxI9KqJvFzD0Cfy1h5cZAJ2kT9KUARjlXcY=";
+    hash = "sha256-FbeeEBAg9ih6DkAsXdU6ruZwkC7A2u2zYBvblpl54q0=";
   };
 
   outputs = [ "out" ] ++ _types;

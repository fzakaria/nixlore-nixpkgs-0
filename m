From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ps3netsrv: 20260913 -> 20261110
Date: Tue, 10 Nov 2026 14:15:17 +0000
Message-ID: <586112.patch.c8223cb79815@nixpkgs.nixlore.dev>
In-Reply-To: <586112@nixpkgs.nixlore.dev>
References: <586112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586112/commits/c8223cb79815c05088c5d9648da9cda8982b118d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3netsrv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/ps3netsrv/package.nix b/pkgs/by-name/ps/ps3netsrv/package.nix
index 23d210f9b403..7c8d1950342d 100644
--- a/pkgs/by-name/ps/ps3netsrv/package.nix
+++ b/pkgs/by-name/ps/ps3netsrv/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "ps3netsrv";
-  version = "20260913";
+  version = "20261110";
 
   src = fetchFromGitHub {
     owner = "aldostools";
     repo = pname;
     tag = version;
-    hash = "sha256-Lsazt178L6oP9AzpKs4MP6aMRFq7HydJ/uVZMYbOWGE=";
+    hash = "sha256-sUr4tfQxzwKN7FW5vsKyJH+6D+oDcHRdKFKuZyslhwM=";
   };
 
   __structuredAttrs = true;

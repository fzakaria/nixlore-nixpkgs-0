From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2026-06-03 -> 0-unstable-2026-10-22
Date: Fri, 23 Oct 2026 20:43:17 +0000
Message-ID: <578042.patch.cd0320246bd2@nixpkgs.nixlore.dev>
In-Reply-To: <578042@nixpkgs.nixlore.dev>
References: <578042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578042/commits/cd0320246bd28440378ae82020794b85ea9291f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index 001d2cdea7e2..63fb30222089 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2026-06-03";
+  version = "0-unstable-2026-10-22";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "641e31f18cff7215";
-    hash = "sha256-AMOb1GHI99Plxdry89ynoLNpvFVpUzkdwffKLhJBKYw=";
+    rev = "0912eae49b4f7fcf";
+    hash = "sha256-KnSHSFvD1qI4UF1jYPyX5/2QsqnQs4RP+W2T9PviImM=";
   };
 
   buildInputs = [ openssl ];

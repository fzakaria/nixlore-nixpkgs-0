From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.m17n: 1.4.41 -> 1.4.42
Date: Sun, 22 Nov 2026 14:27:31 +0000
Message-ID: <591748.patch.3409e734423e@nixpkgs.nixlore.dev>
In-Reply-To: <591748@nixpkgs.nixlore.dev>
References: <591748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591748/commits/3409e734423ea3f28515640a81779dab605843d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
index f01ff04b766a..9ddab913b7ac 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ibus-m17n";
-  version = "1.4.41";
+  version = "1.4.42";
 
   src = fetchFromGitHub {
     owner = "ibus";
     repo = "ibus-m17n";
     rev = version;
-    sha256 = "sha256-Vz0j9+o8GX9sIoUuW35erJdYb7tDYK6UtFYTthnqnrQ=";
+    sha256 = "sha256-esGSwGxf+8eMwaQ1quJRRn9jlui98oDRrTy4lrejCTM=";
   };
 
   nativeBuildInputs = [

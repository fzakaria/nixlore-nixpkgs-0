From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] althttpd: 0-unstable-2026-03-20 -> 0-unstable-2026-06-03
Date: Tue, 28 Apr 2026 09:42:09 +0000
Message-ID: <514372.patch.dd362928d503@nixpkgs.nixlore.dev>
In-Reply-To: <514372@nixpkgs.nixlore.dev>
References: <514372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514372/commits/dd362928d5035ead19f27802676ea6848090dec4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/althttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/althttpd/package.nix b/pkgs/by-name/al/althttpd/package.nix
index d9302fb2669a..001d2cdea7e2 100644
--- a/pkgs/by-name/al/althttpd/package.nix
+++ b/pkgs/by-name/al/althttpd/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "althttpd";
-  version = "0-unstable-2026-03-20";
+  version = "0-unstable-2026-06-03";
 
   src = fetchfossil {
     url = "https://sqlite.org/althttpd/";
-    rev = "a8fac0faaab1f43f";
-    hash = "sha256-Z4kZgCvqY7Kroc6A98s5UH4N8CEUzF+xmdXDRw2Lxtw=";
+    rev = "641e31f18cff7215";
+    hash = "sha256-AMOb1GHI99Plxdry89ynoLNpvFVpUzkdwffKLhJBKYw=";
   };
 
   buildInputs = [ openssl ];

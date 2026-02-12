From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sec: 2.9.3 -> 2.9.4
Date: Thu, 12 Feb 2026 19:04:56 +0000
Message-ID: <489888.patch.6fad9b6b06cc@nixpkgs.nixlore.dev>
In-Reply-To: <489888@nixpkgs.nixlore.dev>
References: <489888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489888/commits/6fad9b6b06ccf23e385ff59bc951e102450beda9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sec/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sec/package.nix b/pkgs/by-name/se/sec/package.nix
index 08295da107c5..b36116f82f89 100644
--- a/pkgs/by-name/se/sec/package.nix
+++ b/pkgs/by-name/se/sec/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sec";
-  version = "2.9.3";
+  version = "2.9.4";
 
   src = fetchFromGitHub {
     owner = "simple-evcorr";
     repo = "sec";
     rev = finalAttrs.version;
-    sha256 = "sha256-iK2v/qCWw4jdSEpx6cwSB98n5iFmbCyJH0lIpUG8pAU=";
+    sha256 = "sha256-XF4Wc1uRz1PrIwDGh9AUsR4s5nij1G+DgZUY8ey2ZJA=";
   };
 
   buildInputs = [ perl ];

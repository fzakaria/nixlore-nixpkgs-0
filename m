From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mari0: 1.6.2 -> 1.6.2-unstable-2023-08-08
Date: Mon, 15 Sep 2025 12:35:39 +0000
Message-ID: <443148.patch.7aa09595a3a6@nixpkgs.nixlore.dev>
In-Reply-To: <443148@nixpkgs.nixlore.dev>
References: <443148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443148/commits/7aa09595a3a62abe5da0fd7eb2c0e1c72a899753
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mari0/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mari0/package.nix b/pkgs/by-name/ma/mari0/package.nix
index 385df03910ee..d18e20da557e 100644
--- a/pkgs/by-name/ma/mari0/package.nix
+++ b/pkgs/by-name/ma/mari0/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "mari0";
-  version = "1.6.2";
+  version = "1.6.2-unstable-2023-08-08";
 
   src = fetchFromGitHub {
     owner = "Stabyourself";
     repo = "mari0";
-    rev = version;
-    sha256 = "1zqaq4w599scsjvy1rsb21fd2r8j3srx9vym4ir9bh666dp36gxa";
+    rev = "57829fd23e783d1a2993b9d64a7f7e6b131e572f";
+    sha256 = "sha256-rmsj6gMTleeWx911j5/sfpfQG54HDtsfsTyPDbEkLhE=";
   };
 
   nativeBuildInputs = [

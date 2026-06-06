From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcsc-tools: 1.7.4 -> 1.7.5
Date: Sat, 06 Jun 2026 05:25:13 +0000
Message-ID: <528663.patch.89a8313cefbf@nixpkgs.nixlore.dev>
In-Reply-To: <528663@nixpkgs.nixlore.dev>
References: <528663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528663/commits/89a8313cefbf68cce589bae9bad688235566d7cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcsc-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcsc-tools/package.nix b/pkgs/by-name/pc/pcsc-tools/package.nix
index e6f72c8e3333..e55135523a00 100644
--- a/pkgs/by-name/pc/pcsc-tools/package.nix
+++ b/pkgs/by-name/pc/pcsc-tools/package.nix
@@ -27,13 +27,13 @@ assert systemdSupport -> dbusSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcsc-tools";
-  version = "1.7.4";
+  version = "1.7.5";
 
   src = fetchFromGitHub {
     owner = "LudovicRousseau";
     repo = "pcsc-tools";
     tag = finalAttrs.version;
-    hash = "sha256-LSu+s/XcO4wM3Yvc1G/70ak+4KW+wKQ9dRm9Fdm+NsE=";
+    hash = "sha256-xakJwBzsZfqSLZ2wwwQoWtNIC82zOwOtm5CEVx4d+q4=";
   };
 
   configureFlags = [

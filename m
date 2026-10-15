From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhangul: 0.2.0 -> 0.2.0-unstable-2026-10-11
Date: Thu, 15 Oct 2026 11:35:24 +0000
Message-ID: <574421.patch.dd37717c47cf@nixpkgs.nixlore.dev>
In-Reply-To: <574421@nixpkgs.nixlore.dev>
References: <574421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574421/commits/dd37717c47cf8c2e5f669e6802de94aca0548c2e
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhangul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libhangul/package.nix b/pkgs/by-name/li/libhangul/package.nix
index caec4833b7df..3061e836d806 100644
--- a/pkgs/by-name/li/libhangul/package.nix
+++ b/pkgs/by-name/li/libhangul/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhangul";
-  version = "0.2.0";
+  version = "0.2.0-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "libhangul";
     repo = "libhangul";
-    hash = "sha256-1cTDsRJpT5TLdJN8D2LfOISWeAOlSO6zKZOaCrTxooM=";
-    tag = "libhangul-${finalAttrs.version}";
+    rev = "23d2cd9d10d516d523d60c562dbcc7ea08139a09";
+    hash = "sha256-OOf2+A7pS74tz9qH4aLwMWjNjvGE2LHA++EQT/G8w0k=";
   };
 
   preAutoreconf = "./autogen.sh";

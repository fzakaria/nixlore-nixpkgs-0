From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmsquic: 2.6.4 -> 2.6.5
Date: Wed, 09 Dec 2026 14:11:59 +0000
Message-ID: <599853.patch.fa819121b8c0@nixpkgs.nixlore.dev>
In-Reply-To: <599853@nixpkgs.nixlore.dev>
References: <599853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599853/commits/fa819121b8c0d870313f3fb498e9abb34032bcd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmsquic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
index a2c2f7ec4de2..529eab94ad9a 100644
--- a/pkgs/by-name/li/libmsquic/package.nix
+++ b/pkgs/by-name/li/libmsquic/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmsquic";
-  version = "2.6.4";
+  version = "2.6.5";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "msquic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+hnOzVtCLEgqTAqXv9YDHVasY4P7iiVVFEwBBn48Grg=";
+    hash = "sha256-nPjVQYduu4njNhhIPMJdw4St/qE+A+jHZAdVlyC8BTg=";
     fetchSubmodules = true;
   };
 

From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doom-bcc: fix version
Date: Wed, 29 Jul 2026 02:39:12 +0000
Message-ID: <546929.patch.6dfbd20cc4cf@nixpkgs.nixlore.dev>
In-Reply-To: <546929@nixpkgs.nixlore.dev>
References: <546929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546929/commits/6dfbd20cc4cfa6a419f19c64be2150df02868bc2
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doom-bcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doom-bcc/package.nix b/pkgs/by-name/do/doom-bcc/package.nix
index b7f95cea620d..a7b463cb8ec7 100644
--- a/pkgs/by-name/do/doom-bcc/package.nix
+++ b/pkgs/by-name/do/doom-bcc/package.nix
@@ -6,7 +6,7 @@
 
 stdenv.mkDerivation {
   pname = "doom-bcc";
-  version = "unstable-2018-01-04";
+  version = "0.8.0-unstable-2018-01-04";
 
   src = fetchFromGitHub {
     owner = "positively-charged";

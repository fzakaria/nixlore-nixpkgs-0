From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textcompare: 0.1.11 -> 0.1.12
Date: Sat, 24 Oct 2026 20:18:01 +0000
Message-ID: <578485.patch.b3ef80c62332@nixpkgs.nixlore.dev>
In-Reply-To: <578485@nixpkgs.nixlore.dev>
References: <578485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578485/commits/b3ef80c62332bd891ff2f3ab1737bd82cac2352b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/textcompare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
index 1aeb7b1fcd5c..b00558641e1c 100644
--- a/pkgs/by-name/te/textcompare/package.nix
+++ b/pkgs/by-name/te/textcompare/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "textcompare";
-  version = "0.1.11";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "josephmawa";
     repo = "TextCompare";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aTRhe2tgP9IIlduaaAffXqRpDgSG08XosHnTxtpmSvU=";
+    hash = "sha256-cS38aNP+4rnn6Vy56MRU8kTsApK9FFDS32GPt+1tT70=";
   };
 
   strictDeps = true;

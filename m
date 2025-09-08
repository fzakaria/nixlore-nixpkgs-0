From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herwig: fix build by providing --with-boost
Date: Mon, 08 Sep 2025 23:12:51 +0000
Message-ID: <441326.patch.2141e390236e@nixpkgs.nixlore.dev>
In-Reply-To: <441326@nixpkgs.nixlore.dev>
References: <441326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441326/commits/2141e390236ea23b5933fa0019b7f4c2ed93c46a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/herwig/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/he/herwig/package.nix b/pkgs/by-name/he/herwig/package.nix
index cf9a4ac9094b..9473750925cd 100644
--- a/pkgs/by-name/he/herwig/package.nix
+++ b/pkgs/by-name/he/herwig/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-thepeg=${thepeg}"
+    "--with-boost=${lib.getDev boost}"
   ];
 
   enableParallelBuilding = true;

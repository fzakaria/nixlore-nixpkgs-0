From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curv: 0.5-unstable-2026-01-23 -> 0.5-unstable-2026-01-30
Date: Sat, 31 Jan 2026 17:39:34 +0000
Message-ID: <485672.patch.b20e83a51f33@nixpkgs.nixlore.dev>
In-Reply-To: <485672@nixpkgs.nixlore.dev>
References: <485672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485672/commits/b20e83a51f337fe160f1cdeedbf9a836f71b48fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index f69186b22704..6e0fc26bccbb 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation {
   pname = "curv";
-  version = "0.5-unstable-2026-01-23";
+  version = "0.5-unstable-2026-01-30";
 
   src = fetchFromCodeberg {
     owner = "doug-moen";
     repo = "curv";
-    rev = "17d03b534c69976ed60936beb8b7cc38e8c12c13";
-    hash = "sha256-qQLcRCha01b6ClUSPO2jMBDJsN28EhqzakTLu1medAQ=";
+    rev = "6a157d444e1d50628af6bb36b6c29bd4681451d5";
+    hash = "sha256-y9cfJYhgQrrerU6r7DYHABkw4LQGqcaagVEbSK7AkOg=";
     fetchSubmodules = true;
   };
 

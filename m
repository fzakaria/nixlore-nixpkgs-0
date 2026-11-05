From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-atlas: 0.16.3 -> 0.16.4
Date: Thu, 05 Nov 2026 10:03:38 +0000
Message-ID: <583549.patch.c51afc7e895d@nixpkgs.nixlore.dev>
In-Reply-To: <583549@nixpkgs.nixlore.dev>
References: <583549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583549/commits/c51afc7e895dbe49cd2081f7fc1d99e1af09397b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-atlas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-atlas/package.nix b/pkgs/by-name/ni/nim-atlas/package.nix
index 590c103265a9..b5e6de86e4e4 100644
--- a/pkgs/by-name/ni/nim-atlas/package.nix
+++ b/pkgs/by-name/ni/nim-atlas/package.nix
@@ -21,12 +21,12 @@ in
 buildNimPackage (
   final: prev: rec {
     pname = "atlas";
-    version = "0.16.3";
+    version = "0.16.4";
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "atlas";
       rev = "${version}";
-      hash = "sha256-Lsb/m1r9NIy44OtdfDvEjPVLjfkXg0/9AUbnOPbXyPM=";
+      hash = "sha256-zEj945h7Aw0dzzy1HBKVeAjHoO9HEW52jxem58N+7Cw=";
     };
     buildInputs = [ openssl ];
     preConfigure = ''

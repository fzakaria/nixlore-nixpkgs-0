From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] chickenPackages: resolve more licenses
Date: Sat, 04 Oct 2025 14:58:39 +0000
Message-ID: <448555.patch.b84e54cac131@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/b84e54cac13156b53a8e89750262b31a451b2a68
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/chicken/5/default.nix b/pkgs/development/compilers/chicken/5/default.nix
index d53588d1b51c..bead4e3f19cf 100644
--- a/pkgs/development/compilers/chicken/5/default.nix
+++ b/pkgs/development/compilers/chicken/5/default.nix
@@ -58,6 +58,7 @@ lib.makeScope newScope (self: {
                 "bsd" = lib.licenses.bsd3;
                 "bsd-1-clause" = lib.licenses.bsd1;
                 "bsd-2-clause" = lib.licenses.bsd2;
+                "bsd-3" = lib.licenses.bsd3;
                 "bsd-3-clause" = lib.licenses.bsd3;
                 "gpl" = lib.licenses.gpl3Only;
                 "gpl-2" = lib.licenses.gpl2Only;
@@ -75,6 +76,7 @@ lib.makeScope newScope (self: {
                 "public-domain" = lib.licenses.publicDomain;
                 "srfi" = lib.licenses.bsd3;
                 "unicode" = lib.licenses.ucd;
+                "unknown" = lib.licenses.free;
                 "zlib-acknowledgement" = lib.licenses.zlib;
               }
             ).${license} or license;

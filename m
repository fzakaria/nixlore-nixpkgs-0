From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helvetica-neue-lt-std: set pname
Date: Sun, 01 Feb 2026 22:10:05 +0000
Message-ID: <486056.patch.d37d67877827@nixpkgs.nixlore.dev>
In-Reply-To: <486056@nixpkgs.nixlore.dev>
References: <486056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486056/commits/d37d67877827051dd3882b6d62669c5783f5fa47
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helvetica-neue-lt-std/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/helvetica-neue-lt-std/package.nix b/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
index cffa36164925..8a8d8a083523 100644
--- a/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
+++ b/pkgs/by-name/he/helvetica-neue-lt-std/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  name = "helvetica-neue-lt-std";
+  pname = "helvetica-neue-lt-std";
   version = "2014.08.16"; # date of most recent file in distribution
 
   src = fetchzip {

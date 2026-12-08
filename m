From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 51.5.0 -> 51.6.0
Date: Tue, 08 Dec 2026 07:04:22 +0000
Message-ID: <599092.patch.ca25d11f86a6@nixpkgs.nixlore.dev>
In-Reply-To: <599092@nixpkgs.nixlore.dev>
References: <599092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599092/commits/ca25d11f86a6362f165318a67b39fccec7de8355
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3eb6f81431dbabde51a3cebf277ef4b1ecdf4782)
---
 pkgs/by-name/ko/komikku/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/komikku/package.nix b/pkgs/by-name/ko/komikku/package.nix
index fbd2780cd492..d0e0b98e7549 100644
--- a/pkgs/by-name/ko/komikku/package.nix
+++ b/pkgs/by-name/ko/komikku/package.nix
@@ -26,14 +26,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "komikku";
-  version = "51.5.0";
+  version = "51.6.0";
   pyproject = false;
 
   src = fetchFromCodeberg {
     owner = "valos";
     repo = "Komikku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eivAkMSalFGP7OpQUblG/0CT4bUszYcvwMwuz5PCF60=";
+    hash = "sha256-+F0pemrT0HMvUaXY6tbPH4Wu5E693qVJfxtyWba4bL4=";
   };
 
   nativeBuildInputs = [

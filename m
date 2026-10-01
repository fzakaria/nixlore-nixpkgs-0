From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python312: 3.12.14 -> 3.12.15
Date: Thu, 01 Oct 2026 19:14:47 +0000
Message-ID: <569137.patch.726dc48a259d@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137/commits/726dc48a259d32e3c0183023b6f83381844c1f08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.12.15/whatsnew/changelog.html

Fixes: CVE-2026-82049, CVE-2026-19445, CVE-2026-15806
(cherry picked from commit 85704e963dcd56b725fac2dcda38ebbe862c1c38)
---
 pkgs/development/interpreters/python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 839cc2a0d79b..d383a8b3957d 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -59,10 +59,10 @@
       sourceVersion = {
         major = "3";
         minor = "12";
-        patch = "14";
+        patch = "15";
         suffix = "";
       };
-      hash = "sha256-XIRir1eQuvQ6MhoVWdvg2wbRvkMA+4X7U8QAYGaOVIo=";
+      hash = "sha256-wsQyGWH6sPuZnWbgzs9SHCqzmUx5koc+qZ4wbBCU/Vo=";
       inherit passthruFun;
     };
 

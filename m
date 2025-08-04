From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.fetchDebianPatch: fix patch name
Date: Mon, 04 Aug 2025 09:04:12 +0000
Message-ID: <430864.patch.7b4572ca905a@nixpkgs.nixlore.dev>
In-Reply-To: <430864@nixpkgs.nixlore.dev>
References: <430864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430864/commits/7b4572ca905a01ad7363eeea484ed39436825dd6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchdebianpatch/tests.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchdebianpatch/tests.nix b/pkgs/build-support/fetchdebianpatch/tests.nix
index 58f3b395d1fc..9cc4c6dd844d 100644
--- a/pkgs/build-support/fetchdebianpatch/tests.nix
+++ b/pkgs/build-support/fetchdebianpatch/tests.nix
@@ -5,7 +5,7 @@
     pname = "pysimplesoap";
     version = "1.16.2";
     debianRevision = "5";
-    patch = "Add-quotes-to-SOAPAction-header-in-SoapClient";
+    patch = "Add-quotes-to-SOAPAction-header-in-SoapClient.patch";
     hash = "sha256-xA8Wnrpr31H8wy3zHSNfezFNjUJt1HbSXn3qUMzeKc0=";
   };
 
@@ -13,7 +13,7 @@
     pname = "libfile-pid-perl";
     version = "1.01";
     debianRevision = "2";
-    patch = "missing-pidfile";
+    patch = "missing-pidfile.patch";
     hash = "sha256-VBsIYyCnjcZLYQ2Uq2MKPK3kF2wiMKvnq0m727DoavM=";
   };
 }

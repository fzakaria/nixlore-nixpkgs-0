From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foomatic-db-engine: 0-unstable-2024-02-10 -> 0-unstable-2026-04-03
Date: Sat, 04 Apr 2026 07:07:59 +0000
Message-ID: <506523.patch.b0b8fdc5e555@nixpkgs.nixlore.dev>
In-Reply-To: <506523@nixpkgs.nixlore.dev>
References: <506523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506523/commits/b0b8fdc5e555370c1353abf7c997c1248cca7b34
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes with this update:

https://github.com/OpenPrinting/foomatic-db-engine/pull/14 Fix typo
https://github.com/OpenPrinting/foomatic-db-engine/pull/15 Fix typo
https://github.com/OpenPrinting/foomatic-db-engine/pull/16 Fix typo
https://github.com/OpenPrinting/foomatic-db-engine/pull/17 Fix usages of "open ... ||"
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index 59f70a550469..b2179b863663 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -18,15 +18,15 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "foomatic-db-engine";
-  version = "0-unstable-2024-02-10";
+  version = "0-unstable-2026-04-13";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db-engine";
-    rev = "a2b12271e145fe3fd34c3560d276a57e928296cb";
-    hash = "sha256-qM12qtGotf9C0cjO9IkmzlW9GWCkT2Um+6dU3mZm3DU=";
+    rev = "e4e7b9cd28ba160428f82bc5234559d1f50e5c42";
+    hash = "sha256-wpGFGr2H2adN4AVrYBNc+f4nE9x7OtzAxF5PkzmieXc=";
   };
 
   outputs = [ "out" ];

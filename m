From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osquery: bump toolchain from 1.1.0 to 1.2.0
Date: Sun, 29 Mar 2026 19:01:46 +0000
Message-ID: <504780.patch.e957709b56a5@nixpkgs.nixlore.dev>
In-Reply-To: <504780@nixpkgs.nixlore.dev>
References: <504780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504780/commits/e957709b56a5164bfe70e4dcc7d2496c6b274b34
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/osquery/osquery-toolchain/releases/tag/1.2.0
---
 pkgs/by-name/os/osquery/toolchain-bin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/os/osquery/toolchain-bin.nix b/pkgs/by-name/os/osquery/toolchain-bin.nix
index 1a22c72a3db1..5cd31ddb0e24 100644
--- a/pkgs/by-name/os/osquery/toolchain-bin.nix
+++ b/pkgs/by-name/os/osquery/toolchain-bin.nix
@@ -6,16 +6,16 @@
 }:
 let
 
-  version = "1.1.0";
+  version = "1.2.0";
 
   dist = {
     "x86_64-linux" = {
       url = "https://github.com/osquery/osquery-toolchain/releases/download/${version}/osquery-toolchain-${version}-x86_64.tar.xz";
-      hash = "sha256-irekR8a0d+T64+ZObgblsLoc4kVBmb6Gv0Qf8dLDCMk=";
+      hash = "sha256-nLwnNsXQ+J0ms75YJHVFT9xb6F3RFJScgFlvuZ4JiYE=";
     };
     "aarch64-linux" = {
       url = "https://github.com/osquery/osquery-toolchain/releases/download/${version}/osquery-toolchain-${version}-aarch64.tar.xz";
-      hash = "sha256-cQlx9AtO6ggIQqHowa+42wQ4YCMCN4Gb+0qqVl2JElw=";
+      hash = "sha256-Vt4LA6H/TsrwJgB03eqrP2WqHbRqwQq5RK4PtGiqsVc=";
     };
   };
 

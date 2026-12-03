From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/42] plasticscm-client-core: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:48 +0000
Message-ID: <597089.patch.72c22e709a49@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/72c22e709a49220d9dce1ee757f5367736a2cf1d
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasticscm-client-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
index 3c90b179b2f2..5af201a896b4 100644
--- a/pkgs/by-name/pl/plasticscm-client-core/package.nix
+++ b/pkgs/by-name/pl/plasticscm-client-core/package.nix
@@ -3,7 +3,7 @@
   extraLibs ? _: [ ],
   extraPkgs ? _: [ ],
   libgcc,
-  libz,
+  zlib,
   plasticscm-client-core-unwrapped,
 }:
 buildFHSEnv {
@@ -26,7 +26,7 @@ buildFHSEnv {
       # Dependencies from the Debian package
       glibc.out
       libgcc
-      libz
+      zlib
       krb5.lib
       lttng-ust.out
       openssl_3_5.out

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-11-29 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 09:13:27 +0000
Message-ID: <596514.patch.06dd9f22ef73@nixpkgs.nixlore.dev>
In-Reply-To: <596514@nixpkgs.nixlore.dev>
References: <596514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596514/commits/06dd9f22ef735a2b3ec88931d4842fd73d7ec421
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 90b5d4b8a537..7164ba15a1c0 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-11-29";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "1650ca70437245b312d24af5a1bd7d415e73297b";
-    hash = "sha256-9OnU7h3qeEbwRP4N65COOi1w94MnZMOXbyab21dIh5M=";
+    rev = "8db8b2e5ff2064f48bb7079bd9904ff8bc98cfb7";
+    hash = "sha256-AXKmKpf+0VstVpIMRMEYGKMqJ4aB7Qs+wxq1ToZjZEc=";
   };
 
   dontConfigure = true;

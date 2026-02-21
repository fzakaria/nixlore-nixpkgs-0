From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] popt: split outputs
Date: Sat, 21 Feb 2026 12:33:02 +0000
Message-ID: <492753.patch.48982549791e@nixpkgs.nixlore.dev>
In-Reply-To: <492753@nixpkgs.nixlore.dev>
References: <492753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492753/commits/48982549791e5e7fb31a32d0a39fbf3ed01f1a93
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/po/popt/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/popt/package.nix b/pkgs/by-name/po/popt/package.nix
index 8647f1e2d94d..b7e84260c1b2 100644
--- a/pkgs/by-name/po/popt/package.nix
+++ b/pkgs/by-name/po/popt/package.nix
@@ -41,6 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
       })
     ];
 
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
   configureFlags = [
     # Otherwise, it configures sysconfdir as $out/etc.
     "--sysconfdir=/etc"

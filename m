From: "Jack Rhoa" <dev@jackrhoa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maccy: 2.7.1 -> 2.8.0
Date: Fri, 06 Nov 2026 17:27:47 +0000
Message-ID: <584099.patch.6baa9531a07c@nixpkgs.nixlore.dev>
In-Reply-To: <584099@nixpkgs.nixlore.dev>
References: <584099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584099/commits/6baa9531a07c22179f2890327a8d72c498fbf1a2
X-GitHub-Login: jackrhoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index 7fda6ab74d99..7559dc7688b8 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maccy";
-  version = "2.7.1";
+  version = "2.8.0";
 
   src = fetchurl {
     url = "https://github.com/p0deje/Maccy/releases/download/${finalAttrs.version}/Maccy.app.zip";
-    hash = "sha256-84iu403gmgx1MWMTA3hdmTi++akhMOIc4QScj1aq0Hc=";
+    hash = "sha256-5oThzgxg18/9OisYLcN71+iMKZZ6ZKQxoscb5lsdJ+A=";
   };
 
   dontUnpack = true;

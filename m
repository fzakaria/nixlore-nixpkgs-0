From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calligraplan: 3.3.0 -> 4.0.1
Date: Thu, 05 Feb 2026 09:00:40 +0000
Message-ID: <487169.patch.67d13e13fa15@nixpkgs.nixlore.dev>
In-Reply-To: <487169@nixpkgs.nixlore.dev>
References: <487169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487169/commits/67d13e13fa15ce0716e8898fbbc88835fdedbe23
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calligraplan/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ca/calligraplan/package.nix b/pkgs/by-name/ca/calligraplan/package.nix
index 0a6f049da2ad..bff4f89c5b92 100644
--- a/pkgs/by-name/ca/calligraplan/package.nix
+++ b/pkgs/by-name/ca/calligraplan/package.nix
@@ -12,23 +12,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calligraplan";
-  version = "3.3.0";
+  version = "4.0.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "office";
     repo = "calligraplan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-szPdRxbzJ2+nmgp+1FwmKZwHEDV8EtbDW/3jsw4J6HI=";
+    hash = "sha256-OD719omgw+RZrFz6qWiFDFB4t6Lvvh2M2QXYAIh0H2I=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://invent.kde.org/office/calligraplan/-/commit/cdd85c895b487a8b3837bf8b864103997e0af544.patch";
-      hash = "sha256-IMoJvvszPuIdWedeU7PQw8ngYmMA7k//wXfT+mZQP88=";
-    })
-  ];
-
   buildInputs = [
     qt5.qtbase
     libsForQt5.kdbusaddons

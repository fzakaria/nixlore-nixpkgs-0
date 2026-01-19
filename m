From: "Dmitry Marakasov" <474217+AMDmi3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] airstrike: fix part of version getting into pname
Date: Mon, 19 Jan 2026 19:45:52 +0000
Message-ID: <481736.patch.ad22c69a45c1@nixpkgs.nixlore.dev>
In-Reply-To: <481736@nixpkgs.nixlore.dev>
References: <481736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481736/commits/ad22c69a45c1eee81c41511e221099076023e1b2
X-GitHub-Login: AMDmi3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airstrike/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/airstrike/package.nix b/pkgs/by-name/ai/airstrike/package.nix
index b08d252d1a24..af846ee1ff87 100644
--- a/pkgs/by-name/ai/airstrike/package.nix
+++ b/pkgs/by-name/ai/airstrike/package.nix
@@ -8,11 +8,11 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "airstrike-pre";
-  version = "6a";
+  pname = "airstrike";
+  version = "pre6a";
 
   src = fetchurl {
-    url = "https://icculus.org/airstrike/airstrike-pre${version}-src.tar.gz";
+    url = "https://icculus.org/airstrike/airstrike-${version}-src.tar.gz";
     sha256 = "1h6rv2zcp84ycmd0kv1pbpqjgwx57dw42x7878d2c2vnpi5jn8qi";
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracelinks: 1.0.2 -> 1.1.0
Date: Wed, 22 Jul 2026 15:39:04 +0000
Message-ID: <544594.patch.10593d10f97d@nixpkgs.nixlore.dev>
In-Reply-To: <544594@nixpkgs.nixlore.dev>
References: <544594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544594/commits/10593d10f97d3cccaf463084341fea5b3a3a6261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracelinks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tracelinks/package.nix b/pkgs/by-name/tr/tracelinks/package.nix
index 4fb898a38786..b1f303c97198 100644
--- a/pkgs/by-name/tr/tracelinks/package.nix
+++ b/pkgs/by-name/tr/tracelinks/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tracelinks";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "flox";
     repo = "tracelinks";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sGC1TdcugitMgafnCZGpwYPqWioX+fRl2ZqDZE9levY=";
+    hash = "sha256-FG8rniiFOHxFal/PgdpbixaOScZZI8WUNpFSj9XR7PE=";
   };
 
   makeFlags = [

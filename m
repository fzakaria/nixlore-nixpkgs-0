From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleng: 20 -> 23
Date: Fri, 13 Feb 2026 21:49:08 +0000
Message-ID: <490233.patch.d4b9d9be58a0@nixpkgs.nixlore.dev>
In-Reply-To: <490233@nixpkgs.nixlore.dev>
References: <490233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490233/commits/d4b9d9be58a018ac9b47116d3a86468db4894719
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Among other changes fixes the build in `master`
https://hydra.nixos.org/build/319902361:

    Error: invalid or malformed declaration: synthesized('$6$f$$5$w$main$2$1' / error, '$5$w$main$2' / 1)
---
 pkgs/by-name/fl/fleng/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fleng/package.nix b/pkgs/by-name/fl/fleng/package.nix
index d48866bb6629..f1b14a8807f9 100644
--- a/pkgs/by-name/fl/fleng/package.nix
+++ b/pkgs/by-name/fl/fleng/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fleng";
-  version = "20";
+  version = "23";
 
   src = fetchurl {
     url = "http://www.call-with-current-continuation.org/fleng/fleng-${finalAttrs.version}.tgz";
-    hash = "sha256-kkouDNbdVGE7vskmu8kISA/RHIGed5vLY/ch4qgew3g=";
+    hash = "sha256-I8ksy3UAah/LTvtNrzjhw5vNUM55ba80ivo4S/r5yHg=";
   };
 
   doCheck = true;

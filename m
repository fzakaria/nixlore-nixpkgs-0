From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kiro-cli-unwrapped: 2.24.0 -> 2.27.1
Date: Mon, 05 Oct 2026 02:23:42 +0000
Message-ID: <570356.patch.e0c643d9ca5f@nixpkgs.nixlore.dev>
In-Reply-To: <570356@nixpkgs.nixlore.dev>
References: <570356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570356/commits/e0c643d9ca5f3dfc666f7eeb7bf937402962a089
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kiro-cli-unwrapped/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
index e4b5b894aa08..9a8c25b8ac6d 100644
--- a/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
+++ b/pkgs/by-name/ki/kiro-cli-unwrapped/package.nix
@@ -17,7 +17,7 @@
 # That is handled by the kiro-cli package, which wraps this one in an FHS env.
 stdenv.mkDerivation (finalAttrs: {
   pname = "kiro-cli-unwrapped";
-  version = "2.24.0";
+  version = "2.27.1";
 
   __structuredAttrs = true;
 
@@ -25,15 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-x86_64-linux.tar.gz";
-        hash = "sha256-qPogMR3/kFn/0YHTOHqnLqzKum3yFx1vMcmiYTi+Kgk=";
+        hash = "sha256-PA1yaKS/tz+OgngiBJl4+leOAgsnGvwQIcdTJgLUXZk=";
       };
       aarch64-linux = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/kirocli-aarch64-linux.tar.gz";
-        hash = "sha256-b/puQvXfkxwf7SIZhkzyVdvjMepEJFkbCR/C8mwH8d8=";
+        hash = "sha256-M61UYsMRG6TvUn8dWL2gip0Zl+Cuc4QafCynNOvLotA=";
       };
       aarch64-darwin = fetchurl {
         url = "https://desktop-release.q.us-east-1.amazonaws.com/${finalAttrs.version}/Kiro%20CLI.dmg";
-        hash = "sha256-AhdEOOrhhYoAtN23ndjN/6YqUYJGadLoeesTLzsfFjc=";
+        hash = "sha256-hQ2hPgZn9bxO9kVSa1ugilDchELNkrrR/8dUanzoGVw=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

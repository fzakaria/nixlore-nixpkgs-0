From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clinfo: 3.0.25.02.14 -> 3.1.26.09.26
Date: Sun, 27 Sep 2026 00:52:10 +0000
Message-ID: <567304.patch.7ae0cb845da6@nixpkgs.nixlore.dev>
In-Reply-To: <567304@nixpkgs.nixlore.dev>
References: <567304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567304/commits/7ae0cb845da65d4698f965167afb9586458f1826
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clinfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clinfo/package.nix b/pkgs/by-name/cl/clinfo/package.nix
index 93e26b017066..0853ddaa0f85 100644
--- a/pkgs/by-name/cl/clinfo/package.nix
+++ b/pkgs/by-name/cl/clinfo/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clinfo";
-  version = "3.0.25.02.14";
+  version = "3.1.26.09.26";
 
   src = fetchFromGitHub {
     owner = "Oblomov";
     repo = "clinfo";
     rev = finalAttrs.version;
-    sha256 = "sha256-UkkrRpmY5vZtTeEqPNYfxAGaJDoTSrNUG9N1Bknozow=";
+    sha256 = "sha256-5lM/6ULfw0xwXOZU2Kvc2h1oY7JBCvbAFuVn8mRvRX8=";
   };
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [

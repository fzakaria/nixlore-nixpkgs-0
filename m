From: "Michael Brantley" <brantley@flox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3: 1.0.9 -> 1.1.0
Date: Wed, 17 Jun 2026 10:36:17 +0000
Message-ID: <532611.patch.b57324890f06@nixpkgs.nixlore.dev>
In-Reply-To: <532611@nixpkgs.nixlore.dev>
References: <532611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532611/commits/b57324890f06e24bca9bd33460d365898489ce9b
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t3/t3/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/t3/t3/package.nix b/pkgs/by-name/t3/t3/package.nix
index 2017c0d57287..b00b6cdede6d 100644
--- a/pkgs/by-name/t3/t3/package.nix
+++ b/pkgs/by-name/t3/t3/package.nix
@@ -8,13 +8,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "t3";
-  version = "1.0.9";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "flox";
     repo = "t3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-42T0qQ3zK1jTRU+gcBzEet5rHZ6QuknCbPdbGPNlETI=";
+    hash = "sha256-49nmFvyA5HtX0rTqG4vrCdQPo78HMF7wIN4StItShB4=";
+    postFetch = "rm -f $out/.flox/env/manifest.lock";
   };
 
   makeFlags = [

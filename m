From: "Jason Odoom" <jasonodoom@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] munge: 0.5.17 -> 0.5.18
Date: Sat, 14 Feb 2026 03:18:51 +0000
Message-ID: <490282.patch.7c6359210685@nixpkgs.nixlore.dev>
In-Reply-To: <490282@nixpkgs.nixlore.dev>
References: <490282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490282/commits/7c6359210685ad58fc015ee38fc47370d443ce0e
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dun/munge/releases/tag/v0.5.18

Fixes: CVE-2026-25506
---
 pkgs/by-name/mu/munge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/munge/package.nix b/pkgs/by-name/mu/munge/package.nix
index 47551a1755b5..f955a5668e56 100644
--- a/pkgs/by-name/mu/munge/package.nix
+++ b/pkgs/by-name/mu/munge/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "munge";
-  version = "0.5.17";
+  version = "0.5.18";
 
   src = fetchFromGitHub {
     owner = "dun";
     repo = "munge";
     rev = "munge-${finalAttrs.version}";
-    sha256 = "sha256-MfxED81P4ipdP4fuxwmpNrAeej3ZH+qiHIt5bSrct1o=";
+    sha256 = "sha256-Hoaldm55E0HC3qqqBS5uZvlgcWepnVLyJNQMB2P/t9Q=";
   };
 
   nativeBuildInputs = [

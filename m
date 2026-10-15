From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysklogd: 2.7.2 -> 2.8.0
Date: Thu, 15 Oct 2026 18:24:01 +0000
Message-ID: <574548.patch.09f623120c0b@nixpkgs.nixlore.dev>
In-Reply-To: <574548@nixpkgs.nixlore.dev>
References: <574548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574548/commits/09f623120c0b77740137ff453b03d5e03bc31357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysklogd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/sysklogd/package.nix b/pkgs/by-name/sy/sysklogd/package.nix
index e5bba4dd5e93..b72d36da393d 100644
--- a/pkgs/by-name/sy/sysklogd/package.nix
+++ b/pkgs/by-name/sy/sysklogd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sysklogd";
-  version = "2.7.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "sysklogd";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HwzqWZox5qc/TvCafx4XjA4njQhcHBS0gZthqPzONHk=";
+    hash = "sha256-VR8VohyGQyCbGBz8freZQeDIzIkXTtAyOvTCoTMOpAs=";
   };
 
   nativeBuildInputs = [

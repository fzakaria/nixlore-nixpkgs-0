From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mswatch: fix version; enable strictDeps, structuredAttrs
Date: Sun, 27 Sep 2026 00:23:20 +0000
Message-ID: <567293.patch.dab18b461b2e@nixpkgs.nixlore.dev>
In-Reply-To: <567293@nixpkgs.nixlore.dev>
References: <567293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567293/commits/dab18b461b2e232b39b5c14e94048d3f21f71b74
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mswatch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ms/mswatch/package.nix b/pkgs/by-name/ms/mswatch/package.nix
index 21d65737dd32..2c1d4b461ea4 100644
--- a/pkgs/by-name/ms/mswatch/package.nix
+++ b/pkgs/by-name/ms/mswatch/package.nix
@@ -12,7 +12,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "mswatch";
   # Stable release won't compile successfully
-  version = "unstable-2018-11-21";
+  version = "1.2.0-unstable-2018-11-21";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchsvn {
     url = "svn://svn.code.sf.net/p/mswatch/code/trunk";

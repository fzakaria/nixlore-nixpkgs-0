From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maxfetch: fix version; enable strictDeps, structuredAttrs
Date: Sat, 26 Sep 2026 22:17:46 +0000
Message-ID: <567258.patch.0dcf084c595f@nixpkgs.nixlore.dev>
In-Reply-To: <567258@nixpkgs.nixlore.dev>
References: <567258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567258/commits/0dcf084c595f88d157acaa125bfe9412137f832e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maxfetch/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/maxfetch/package.nix b/pkgs/by-name/ma/maxfetch/package.nix
index c873f828bd34..aec90d87fdc9 100644
--- a/pkgs/by-name/ma/maxfetch/package.nix
+++ b/pkgs/by-name/ma/maxfetch/package.nix
@@ -10,7 +10,10 @@
 
 stdenvNoCC.mkDerivation {
   pname = "maxfetch";
-  version = "unstable-2023-07-31";
+  version = "1.2.0-unstable-2023-07-31";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "natewhar";

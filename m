From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit-machines: 358 -> 359
Date: Fri, 30 Oct 2026 03:46:17 +0000
Message-ID: <580799.patch.af77692ea84d@nixpkgs.nixlore.dev>
In-Reply-To: <580799@nixpkgs.nixlore.dev>
References: <580799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580799/commits/af77692ea84d7f3525cdf4aaf3b225b0d232d161
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-machines/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cockpit-machines/package.nix b/pkgs/by-name/co/cockpit-machines/package.nix
index e9f28eac7895..f1324dfa5ede 100644
--- a/pkgs/by-name/co/cockpit-machines/package.nix
+++ b/pkgs/by-name/co/cockpit-machines/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cockpit-machines";
-  version = "358";
+  version = "359";
 
   src = fetchFromGitHub {
     owner = "cockpit-project";
     repo = "cockpit-machines";
     tag = finalAttrs.version;
-    hash = "sha256-cUjJV8t1NCMh6X6MyKZhVV+LKPnhcHzROHPjz0TzXBw=";
+    hash = "sha256-RvhSKIbANXO4hWbdNGPMsO6z1vDXn8rNaQJ1FGH8FRs=";
 
     fetchSubmodules = true;
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";

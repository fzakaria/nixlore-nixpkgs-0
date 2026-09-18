From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: 1.0.1 -> 1.0.2
Date: Fri, 18 Sep 2026 12:47:58 +0000
Message-ID: <564579.patch.cac97ae76a1e@nixpkgs.nixlore.dev>
In-Reply-To: <564579@nixpkgs.nixlore.dev>
References: <564579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564579/commits/cac97ae76a1eb3ccc9cea58c94a18feded5aeefe
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 31afdf0a5864..10dfbe81dacc 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -22,7 +22,7 @@
 }:
 
 let
-  version = "1.0.1";
+  version = "1.0.2";
   updateScript = gitUpdater {
     rev-prefix = "v";
     ignoredVersions = "rc";
@@ -47,7 +47,7 @@ if enableEnterprise then
 
     src = fetchurl {
       url = "https://downloads.openobserve.ai/releases/o2-enterprise/v${finalAttrs.version}/openobserve-ee-v${finalAttrs.version}-linux-amd64-musl.tar.gz";
-      hash = "sha256-dcdprmmIIF/8QfrWYkLspFjqTDUuHHE4RFpUPSHIqcA=";
+      hash = "sha256-W8nKGI4Cq4nIW9JkNecRroKSTxHWYzCapSicW5rlJnw=";
     };
 
     # The tarball is a single flat `openobserve` binary.
@@ -139,7 +139,7 @@ else
         owner = "openobserve";
         repo = "openobserve";
         tag = "v${finalAttrs.version}";
-        hash = "sha256-rC4aykzrcMskAtEyW3XJyAYG4H0p+mTe66uyrfZr+3U=";
+        hash = "sha256-hO4gdMGCJ/LVI3JoUyZxv3RK3TQ9FqDz9lJV7szeP3E=";
       };
 
       patches = [

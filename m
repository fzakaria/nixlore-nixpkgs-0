From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubble: 1.20.4 -> 1.20.5
Date: Tue, 08 Dec 2026 00:21:01 +0000
Message-ID: <599025.patch.7918e2bd74bd@nixpkgs.nixlore.dev>
In-Reply-To: <599025@nixpkgs.nixlore.dev>
References: <599025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599025/commits/7918e2bd74bdfd166321f88e06956e5c1f07b8cd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubble/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hu/hubble/package.nix b/pkgs/by-name/hu/hubble/package.nix
index 34fdc218c81b..3d093bcd9324 100644
--- a/pkgs/by-name/hu/hubble/package.nix
+++ b/pkgs/by-name/hu/hubble/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule rec {
   pname = "hubble";
-  version = "1.20.4";
+  version = "1.20.5";
 
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "hubble";
     tag = "v${version}";
-    hash = "sha256-ul/WDnRXEThepFXqxtxQVYDD2T1XcYmi+Rk8kQhqE40=";
+    hash = "sha256-CshG6b6tRTnMRyt+MbNv/aOTucCcdog57UhFAJ2LRhA=";
   };
 
   nativeBuildInputs = [

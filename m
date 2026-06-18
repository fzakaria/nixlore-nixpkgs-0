From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planarity: 4.0.1.0 -> 5.1.0.0
Date: Thu, 18 Jun 2026 12:43:57 +0000
Message-ID: <532967.patch.f25623cabd45@nixpkgs.nixlore.dev>
In-Reply-To: <532967@nixpkgs.nixlore.dev>
References: <532967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532967/commits/f25623cabd45b10df98c1173871a480db014f7b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/planarity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/planarity/package.nix b/pkgs/by-name/pl/planarity/package.nix
index d0b193919a9f..f726acc54305 100644
--- a/pkgs/by-name/pl/planarity/package.nix
+++ b/pkgs/by-name/pl/planarity/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "planarity";
-  version = "4.0.1.0";
+  version = "5.1.0.0";
 
   src = fetchFromGitHub {
     owner = "graph-algorithms";
     repo = "edge-addition-planarity-suite";
     rev = "Version_${finalAttrs.version}";
-    sha256 = "sha256-uSCQSn3LRi3eQynh71fs1xhVIrPcOqVyGzdHAK9xj7E=";
+    sha256 = "sha256-PiBSj0ckCnNvAhjabCyM+m1wrZTrAtq10zVnTVNaC0A=";
   };
 
   nativeBuildInputs = [

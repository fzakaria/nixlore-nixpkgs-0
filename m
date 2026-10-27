From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioghost: 0.4.32 -> 0.4.34
Date: Tue, 27 Oct 2026 06:24:23 +0000
Message-ID: <579552.patch.fd704d3ee4c1@nixpkgs.nixlore.dev>
In-Reply-To: <579552@nixpkgs.nixlore.dev>
References: <579552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579552/commits/fd704d3ee4c1f0d7e9699d1dca14d6ac23331629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioghost/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioghost/default.nix b/pkgs/development/python-modules/aioghost/default.nix
index ef9214aa75a8..5b15d3d23d3d 100644
--- a/pkgs/development/python-modules/aioghost/default.nix
+++ b/pkgs/development/python-modules/aioghost/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioghost";
-  version = "0.4.32";
+  version = "0.4.34";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "aioghost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-20rwEVEJ7SxNLDlV9hKhw9aywaECCFW6ZP9mh0F2CaQ=";
+    hash = "sha256-/3B2ZoTyfa+3ceVW5nZltkfqD61RxrNxouNRYdEkfU0=";
   };
 
   build-system = [ hatchling ];

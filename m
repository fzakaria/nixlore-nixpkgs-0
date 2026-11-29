From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfcpsim: 1.5.9 -> 1.5.11
Date: Sun, 29 Nov 2026 14:24:00 +0000
Message-ID: <595055.patch.e8ab014b2765@nixpkgs.nixlore.dev>
In-Reply-To: <595055@nixpkgs.nixlore.dev>
References: <595055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595055/commits/e8ab014b2765730e4f9a3498189a45451c9893cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfcpsim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pfcpsim/package.nix b/pkgs/by-name/pf/pfcpsim/package.nix
index 0fbf682c4a37..4809f0064383 100644
--- a/pkgs/by-name/pf/pfcpsim/package.nix
+++ b/pkgs/by-name/pf/pfcpsim/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pfcpsim";
-  version = "1.5.9";
+  version = "1.5.11";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "omec-project";
     repo = "pfcpsim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Goc7t7aS/Py5a7daJzgEvdsm/qfZnKM/owHzZPDmJw=";
+    hash = "sha256-Ul/HZ0nTk8AY2Mn5Or/SiZA8X+9NhsggPRi/NN38xGo=";
   };
 
-  vendorHash = "sha256-iLE7eI1cXrZVTNMX5kjxkTqiPlsFVKOUZHsBlLHWt8U=";
+  vendorHash = "sha256-PX07kWzVX/ndwHoBhD2TOGo3BnIozo0zpqVlDB7RYas=";
 
   # Fuzzing cannot be performed without user plane function (upf)
   checkFlags = [ "-skip=^Fuzz$" ];

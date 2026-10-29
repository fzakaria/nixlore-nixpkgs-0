From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pfcpsim: 1.5.8 -> 1.5.9
Date: Thu, 29 Oct 2026 03:26:49 +0000
Message-ID: <580365.patch.b50e86e652ed@nixpkgs.nixlore.dev>
In-Reply-To: <580365@nixpkgs.nixlore.dev>
References: <580365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580365/commits/b50e86e652edd8ba413138ce714832f96b1fbe48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pfcpsim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pf/pfcpsim/package.nix b/pkgs/by-name/pf/pfcpsim/package.nix
index 0ca316481ac0..0fbf682c4a37 100644
--- a/pkgs/by-name/pf/pfcpsim/package.nix
+++ b/pkgs/by-name/pf/pfcpsim/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "pfcpsim";
-  version = "1.5.8";
+  version = "1.5.9";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "omec-project";
     repo = "pfcpsim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-au2Q5FfyMKuHc1bFVKnpB87rMlhTH1U+R+d0Fw4s2iQ=";
+    hash = "sha256-2Goc7t7aS/Py5a7daJzgEvdsm/qfZnKM/owHzZPDmJw=";
   };
 
-  vendorHash = "sha256-QQDtIey1NDNxf4JnXpzXNXlsEARTq6rAaBiXdWophU4=";
+  vendorHash = "sha256-iLE7eI1cXrZVTNMX5kjxkTqiPlsFVKOUZHsBlLHWt8U=";
 
   # Fuzzing cannot be performed without user plane function (upf)
   checkFlags = [ "-skip=^Fuzz$" ];

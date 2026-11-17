From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenv: 4.15.1 -> 4.16.4
Date: Tue, 17 Nov 2026 17:22:18 +0000
Message-ID: <589590.patch.b73de5300a40@nixpkgs.nixlore.dev>
In-Reply-To: <589590@nixpkgs.nixlore.dev>
References: <589590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589590/commits/b73de5300a407092e47334f972bf0af3f96453c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenv/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tenv/package.nix b/pkgs/by-name/te/tenv/package.nix
index 65c11ae1c35f..f13b64f37023 100644
--- a/pkgs/by-name/te/tenv/package.nix
+++ b/pkgs/by-name/te/tenv/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tenv";
-  version = "4.15.1";
+  version = "4.16.4";
 
   src = fetchFromGitHub {
     owner = "tofuutils";
     repo = "tenv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E4wfG9KeW+v+KcizS9ut0S5gHzvPiChaP6uGRsXfkE4=";
+    hash = "sha256-bb0FzcjWnapFEjaQBX5u1Amny6cBDy5sj4Lr02ZbHJA=";
   };
 
-  vendorHash = "sha256-rZBHSlP1cRB2xzVbFLyd32q9vYPytv9nCpcjQqkei+w=";
+  vendorHash = "sha256-HRBkamzY1SPC/Wz+z2aXzwOwniWE90PbIH2GRee3Y3I=";
 
   excludedPackages = [ "tools" ];
 

From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/44] i3-wk-switch: switch to hash
Date: Wed, 18 Feb 2026 16:33:27 +0000
Message-ID: <491803.patch.98e343d84e92@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/98e343d84e922aca1d1f26af74e6d2d7cddf97c2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/i3/i3-wk-switch/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/i3/i3-wk-switch/package.nix b/pkgs/by-name/i3/i3-wk-switch/package.nix
index 41a9523303bb..60ae67e9bf4c 100644
--- a/pkgs/by-name/i3/i3-wk-switch/package.nix
+++ b/pkgs/by-name/i3/i3-wk-switch/package.nix
@@ -13,7 +13,7 @@ python3Packages.buildPythonApplication {
     owner = "tmfink";
     repo = "i3-wk-switch";
     rev = "a618cb8f52120aa8d533bb7c0c8de3ff13b3dc06";
-    sha256 = "0ci0w5igjk5xa8x4rx17cpgmdkamwjmavxhp0vp6213cl93ybjhz";
+    hash = "sha256-H8rlR6JsBGHuBhf2rarkVc1W32Un9Ew6Ur1M+WLhIDI=";
   };
 
   propagatedBuildInputs = with python3Packages; [ i3ipc ];

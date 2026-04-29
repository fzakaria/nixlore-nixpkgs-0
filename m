From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lora: 3.021 -> .3021
Date: Wed, 29 Apr 2026 23:19:03 +0000
Message-ID: <514888.patch.be70b68105e1@nixpkgs.nixlore.dev>
In-Reply-To: <514888@nixpkgs.nixlore.dev>
References: <514888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514888/commits/be70b68105e129f2ff62a9f36eda3017620934a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lora/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
index 7e1a849c5080..87911bb99f71 100644
--- a/pkgs/by-name/lo/lora/package.nix
+++ b/pkgs/by-name/lo/lora/package.nix
@@ -8,7 +8,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lora";
-  version = "3.021";
+  version = ".3021";
 
   src = fetchFromGitHub {
     owner = "cyrealtype";

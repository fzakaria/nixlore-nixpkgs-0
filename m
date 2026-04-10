From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfenv: Add missing __structuredAttrs = true
Date: Fri, 10 Apr 2026 15:43:31 +0000
Message-ID: <508653.patch.4631e6e78db1@nixpkgs.nixlore.dev>
In-Reply-To: <508653@nixpkgs.nixlore.dev>
References: <508653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508653/commits/4631e6e78db146ad84b6e61645d5faaa27cf4138
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/tf/tfenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index 735853aacc08..fee5db080b1a 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -13,6 +13,8 @@
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+
   pname = "tfenv";
   version = "3.0.0";
 

From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jtdx: fix invalid unstable version scheme
Date: Tue, 22 Sep 2026 13:50:50 +0000
Message-ID: <565856.patch.229d54385c3b@nixpkgs.nixlore.dev>
In-Reply-To: <565856@nixpkgs.nixlore.dev>
References: <565856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565856/commits/229d54385c3b0bb711439c2c39d0e93b765a0232
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/jt/jtdx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
index 7204d9669390..d768c8247d5a 100644
--- a/pkgs/by-name/jt/jtdx/package.nix
+++ b/pkgs/by-name/jt/jtdx/package.nix
@@ -6,7 +6,7 @@
 }:
 wsjtx.overrideAttrs (old: {
   pname = "jtdx";
-  version = "unstable-2022-03-01";
+  version = "159";
   src = fetchgit {
     url = "https://github.com/jtdx-project/jtdx.git";
     rev = "2a0e2bea8c66c9ca94d2ea8034cf83a68cfa40eb";

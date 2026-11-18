From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mackerel-agent: 0.87.2 -> 0.87.3
Date: Wed, 18 Nov 2026 05:17:55 +0000
Message-ID: <589757.patch.4d86fccea253@nixpkgs.nixlore.dev>
In-Reply-To: <589757@nixpkgs.nixlore.dev>
References: <589757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589757/commits/4d86fccea253788db0472d2b5486f0f2741421c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mackerel-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mackerel-agent/package.nix b/pkgs/by-name/ma/mackerel-agent/package.nix
index 448a7e370066..284e09f0c4a4 100644
--- a/pkgs/by-name/ma/mackerel-agent/package.nix
+++ b/pkgs/by-name/ma/mackerel-agent/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mackerel-agent";
-  version = "0.87.2";
+  version = "0.87.3";
 
   src = fetchFromGitHub {
     owner = "mackerelio";
     repo = "mackerel-agent";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-U5Imm0Xp6Aj6J6TO/zPSNfSwWx/qp2Gql6sBkiQeTxs=";
+    sha256 = "sha256-oNGo59TnLsjgrmXkLCmwv6zrNCKAM/ckZk+J55LNvn8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

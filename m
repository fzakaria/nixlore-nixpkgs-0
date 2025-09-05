From: "agentelement" <agentelement@agentelement.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rocmPackages: remove gfx1151 from CK
Date: Fri, 05 Sep 2025 08:36:19 +0000
Message-ID: <440359.patch.f781c49241ca@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359/commits/f781c49241ca98808eb7d36f0316bc771e562d34
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/composable_kernel/base.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
index 4964e4b02604..251efb63946d 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/base.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
@@ -25,7 +25,6 @@
       "gfx1100"
       "gfx1101"
       "gfx1102"
-      "gfx1151"
       "gfx1200"
       "gfx1201"
     ]

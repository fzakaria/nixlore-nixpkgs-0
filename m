From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kyverno: add CPE parts
Date: Sun, 27 Sep 2026 11:22:42 +0000
Message-ID: <567438.patch.dc949ee5179b@nixpkgs.nixlore.dev>
In-Reply-To: <567438@nixpkgs.nixlore.dev>
References: <567438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567438/commits/dc949ee5179b82072a4f1e1795dc77e5eda3579d
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/ky/kyverno/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ky/kyverno/package.nix b/pkgs/by-name/ky/kyverno/package.nix
index c91b2123442e..e32af676d0b0 100644
--- a/pkgs/by-name/ky/kyverno/package.nix
+++ b/pkgs/by-name/ky/kyverno/package.nix
@@ -60,5 +60,6 @@ buildGoModule (finalAttrs: {
       LorenzBischof
       Scrumplex
     ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "kyverno" finalAttrs.version;
   };
 })

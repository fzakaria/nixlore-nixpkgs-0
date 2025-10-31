From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/82] jasp-desktop: add viridis dependency
Date: Fri, 31 Oct 2025 23:07:00 +0000
Message-ID: <457385.patch.efe7ca8dfb4e@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/efe7ca8dfb4ece376c520687f0616dad03266528
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ja/jasp-desktop/modules.nix b/pkgs/by-name/ja/jasp-desktop/modules.nix
index 8b743c851d2b..b6201ce2e829 100644
--- a/pkgs/by-name/ja/jasp-desktop/modules.nix
+++ b/pkgs/by-name/ja/jasp-desktop/modules.nix
@@ -627,6 +627,7 @@ in
         pwr
         jaspBase
         jaspGraphs
+        viridis
       ];
     };
     jaspPredictiveAnalytics = buildJaspModule {

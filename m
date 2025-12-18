From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] terraform-providers.oboukili_argocd: remove
Date: Thu, 18 Dec 2025 18:14:10 +0000
Message-ID: <472125.patch.9a3f6519f85e@nixpkgs.nixlore.dev>
In-Reply-To: <472125@nixpkgs.nixlore.dev>
References: <472125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472125/commits/9a3f6519f85eb92e77dd784e7178196e6c101164
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix           | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index b08f8a18ebac..5b20ed9c5f2e 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -127,6 +127,7 @@ let
       vra7 = archived "vra7" "2025/10";
       ccloud = removed "ccloud" "2025/11. Try sap-cloud-infrastructure_sci instead.";
       sapcc_ccloud = removed "sapcc_ccloud" "2025/11. Try sap-cloud-infrastructure_sci instead.";
+      oboukili_argocd = removed "oboukili_argocd" "2025/12. Try argoproj-labs_argocd instead.";
     };
 
   # added 2025-10-12

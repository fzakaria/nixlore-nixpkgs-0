From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kubernetes-helmPlugins.helm-unittest: add booxter as maintainer
Date: Thu, 25 Sep 2025 16:03:31 +0000
Message-ID: <446075.patch.a7370fb58d34@nixpkgs.nixlore.dev>
In-Reply-To: <446075@nixpkgs.nixlore.dev>
References: <446075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446075/commits/a7370fb58d3444122f99e9414367f48bf510b8c5
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-unittest.nix        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
index bbab03e78ab4..86b1f78a2340 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
@@ -46,6 +46,9 @@ buildGoModule {
     description = "BDD styled unit test framework for Kubernetes Helm charts as a Helm plugin";
     homepage = "https://github.com/helm-unittest/helm-unittest";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ yurrriq ];
+    maintainers = with lib.maintainers; [
+      booxter
+      yurrriq
+    ];
   };
 }

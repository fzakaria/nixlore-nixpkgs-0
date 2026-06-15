From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraform-providers.*: set rev to tag
Date: Mon, 15 Jun 2026 05:56:39 +0000
Message-ID: <531890.patch.1155451c9c8b@nixpkgs.nixlore.dev>
In-Reply-To: <531890@nixpkgs.nixlore.dev>
References: <531890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531890/commits/1155451c9c8b484606925631f11df4a422f037fa
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../networking/cluster/terraform-providers/default.nix          | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index c1ef75053831..92eb56a02c4f 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -57,10 +57,10 @@ let
       ];
       src = mkProviderFetcher {
         name = "source-${rev}";
+        tag = rev;
         inherit
           owner
           repo
-          rev
           hash
           ;
       };

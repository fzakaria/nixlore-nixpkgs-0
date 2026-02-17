From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kanidm_1_9: 1.9.0-pre -> 1.9.0
Date: Tue, 17 Feb 2026 02:15:56 +0000
Message-ID: <491245.patch.f2094dd5dfe2@nixpkgs.nixlore.dev>
In-Reply-To: <491245@nixpkgs.nixlore.dev>
References: <491245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491245/commits/f2094dd5dfe29cc452cf3a30517b50ab31e1b61d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kanidm/kanidm/releases/tag/v1.9.0
---
 pkgs/servers/kanidm/1_9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/kanidm/1_9.nix b/pkgs/servers/kanidm/1_9.nix
index dc28c164a77c..d55d5d3a3fe8 100644
--- a/pkgs/servers/kanidm/1_9.nix
+++ b/pkgs/servers/kanidm/1_9.nix
@@ -1,5 +1,5 @@
 import ./generic.nix {
-  version = "1.9.0-pre";
-  hash = "sha256-p+dZWG9czUtK7IaifM/1CbXfpLhKPBflL/uDqHtHwHA=";
+  version = "1.9.0";
+  hash = "sha256-PAYD+CSvDVtx5SFRtTogbu7Az+9WFVeFL/76Dr/pOog=";
   cargoHash = "sha256-razlbe5VEiWz427dShvWT/rVuvBh5Re/z1vXsVQGOgM=";
 }

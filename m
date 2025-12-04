From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/headscale: cleanup format
Date: Thu, 04 Dec 2025 11:48:36 +0000
Message-ID: <467811.patch.433cb237279d@nixpkgs.nixlore.dev>
In-Reply-To: <467811@nixpkgs.nixlore.dev>
References: <467811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467811/commits/433cb237279d7ea8be9f7d5ed48f92e32408ed4a
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/networking/headscale.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 7dd98d90d246..d18261ac533c 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -370,6 +370,13 @@ in
                 description = ''
                   Extra DNS records to expose to clients.
                 '';
+                example = ''
+                  [ {
+                    name = "grafana.tailnet.example.com";
+                    type = "A";
+                    example = "100.64.0.3";
+                  } ]
+                '';
               };
 
               search_domains = lib.mkOption {

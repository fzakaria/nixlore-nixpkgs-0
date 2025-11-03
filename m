From: "Pim Snel" <post@pimsnel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] remove shebang which is set automatically
Date: Mon, 03 Nov 2025 19:57:04 +0000
Message-ID: <458221.patch.a48fc17bb706@nixpkgs.nixlore.dev>
In-Reply-To: <458221@nixpkgs.nixlore.dev>
References: <458221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458221/commits/a48fc17bb7062167b12a9f13050a3d3ef5a4182a
X-GitHub-Login: mipmip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/web-apps/documenso.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/documenso.nix b/nixos/modules/services/web-apps/documenso.nix
index 9da427bb5298..d5644c16afb9 100644
--- a/nixos/modules/services/web-apps/documenso.nix
+++ b/nixos/modules/services/web-apps/documenso.nix
@@ -181,7 +181,6 @@ in
           after = [ "documenso-server.service" ];
 
           script = ''
-            #!${pkgs.bash}/bin/bash
             export PKG_CONFIG_PATH=${pkgs.openssl.dev}/lib/pkgconfig;
             export PRISMA_QUERY_ENGINE_LIBRARY=${pkgs.prisma-engines}/lib/libquery_engine.node
             export PRISMA_QUERY_ENGINE_BINARY=${pkgs.prisma-engines}/bin/query-engine

From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/traefik: add jackr and sigmasquadron to maintainers Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Date: Mon, 29 Sep 2025 10:35:50 +0000
Message-ID: <447135.patch.176bd69c9249@nixpkgs.nixlore.dev>
In-Reply-To: <447135@nixpkgs.nixlore.dev>
References: <447135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447135/commits/176bd69c9249019e47d6d279ac49ddf55a193038
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index 0efe7da03a2c..27ad89975353 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -194,4 +194,9 @@ in
 
     users.groups.traefik = { };
   };
+
+  meta.maintainers = with lib.maintainers; [
+    jackr
+    sigmasquadron
+  ];
 }

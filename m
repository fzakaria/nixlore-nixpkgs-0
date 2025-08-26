From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/traefik: add jackr and sigmasquadron to maintainers Co-authored-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Date: Tue, 26 Aug 2025 10:15:20 +0000
Message-ID: <437073.patch.8e710cce4dc5@nixpkgs.nixlore.dev>
In-Reply-To: <437073@nixpkgs.nixlore.dev>
References: <437073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437073/commits/8e710cce4dc5ff515d18405bb93f2471b1fdd575
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/traefik.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index ecc981ef07ab..b45a9fa9fbf6 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -201,4 +201,9 @@ in
 
     users.groups.traefik = { };
   };
+
+  meta.maintainers = with lib.maintainers; [
+    jackr
+    sigmasquadron
+  ];
 }

From: "Byte Flavour" <synapse@byteflavour.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/zitadel: use PostgreSQL in the settings example
Date: Mon, 07 Sep 2026 21:39:48 +0000
Message-ID: <561044.patch.20b6221141e4@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044/commits/20b6221141e464fa1020d4cec1a9383f6967540e
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CockroachDB support was removed upstream in ZITADEL 3.0.0, so the
example no longer describes a working configuration.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/web-apps/zitadel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index f936c11ecd13..c160d61df578 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -131,7 +131,7 @@ in
               CertPath = "/path/to/cert.pem";
               KeyPath = "/path/to/cert.key";
             };
-            Database.cockroach.Host = "db.example.com";
+            Database.postgres.Host = "db.example.com";
           };
         '';
         description = ''

From: "Bart Louwers" <bart@emeel.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: fix rendering issue in postgresql documentation
Date: Fri, 26 Dec 2025 20:26:35 +0000
Message-ID: <474426.patch.b7343ece654e@nixpkgs.nixlore.dev>
In-Reply-To: <474426@nixpkgs.nixlore.dev>
References: <474426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474426/commits/b7343ece654e405192c915eb47037425f7de7dc1
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 7ff4df971915..d90c503eeab7 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -173,7 +173,7 @@ These instructions are also applicable to other versions.
 
 Major PostgreSQL upgrades require a downtime and a few imperative steps to be called. This is the case because
 each major version has some internal changes in the databases' state. Because of that,
-NixOS places the state into {file}`/var/lib/postgresql/<version>` where each `version`
+NixOS places the state into {file}`/var/lib/postgresql/$psqlSchema` where `$psqlSchema`
 can be obtained like this:
 ```
 $ nix-instantiate --eval -A postgresql_15.psqlSchema

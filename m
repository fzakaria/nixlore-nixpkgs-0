From: "kggx" <v36qpk0d@b-raum.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] databricks-cli: add kggx as maintainer
Date: Sat, 31 Jan 2026 08:22:09 +0000
Message-ID: <485576.patch.5c588d0291a8@nixpkgs.nixlore.dev>
In-Reply-To: <485576@nixpkgs.nixlore.dev>
References: <485576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485576/commits/5c588d0291a880158dbed75c85f47f0520159e01
X-GitHub-Login: kggx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index ceb5acadf01f..595e1bfae92c 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -99,6 +99,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       kfollesdal
       taranarmo
+      kggx
     ];
   };
 })

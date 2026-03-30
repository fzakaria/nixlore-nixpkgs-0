From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] nixos/tests/radicle-ci-broker: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:19 +0000
Message-ID: <505062.patch.c15fda1e559f@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/c15fda1e559f8b1aab17d0469dfdb6953ac33e4a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6422f90ca9ba54a4e6be1439f117a050435ab40f)
---
 nixos/tests/radicle-ci-broker.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/radicle-ci-broker.nix b/nixos/tests/radicle-ci-broker.nix
index bfb0f39b5b40..8c16cebf6988 100644
--- a/nixos/tests/radicle-ci-broker.nix
+++ b/nixos/tests/radicle-ci-broker.nix
@@ -16,7 +16,7 @@ in
 
 {
   name = "radicle-ci-broker";
-  meta.maintainers = with lib.maintainers; [ defelo ];
+  meta.maintainers = lib.teams.radicle.members;
 
   nodes.seed = {
     services.radicle = {

From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/commafeed: remove unused `lib` variable
Date: Wed, 28 Jan 2026 15:05:59 +0000
Message-ID: <484753.patch.5313d80a24d0@nixpkgs.nixlore.dev>
In-Reply-To: <484753@nixpkgs.nixlore.dev>
References: <484753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484753/commits/5313d80a24d0a6cc2f40498e7b6c0297609d8fa1
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/commafeed.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/commafeed.nix b/nixos/tests/commafeed.nix
index 18c5df00265f..d825cda4eb8d 100644
--- a/nixos/tests/commafeed.nix
+++ b/nixos/tests/commafeed.nix
@@ -1,4 +1,4 @@
-{ lib, ... }:
+{ ... }:
 {
   name = "commafeed";
 

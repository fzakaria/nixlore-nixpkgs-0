From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/reframe: add to module-list.nix
Date: Sat, 16 May 2026 23:48:16 +0000
Message-ID: <521128.patch.a5d787b8b4b2@nixpkgs.nixlore.dev>
In-Reply-To: <521128@nixpkgs.nixlore.dev>
References: <521128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521128/commits/a5d787b8b4b20ef05fa5bd6e06f5ff7b951303bd
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someday I'll get this module right.... It's not obviously mentioned in
docs that this is needed, just one mention that does not explicitly say
you need to add your module to it.

Assisted-by: pi:gpt-5.3-codex
---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 370dc1fc5ee1..da701cd16507 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1366,6 +1366,7 @@
   ./services/networking/rdnssd.nix
   ./services/networking/realm.nix
   ./services/networking/redsocks.nix
+  ./services/networking/reframe.nix
   ./services/networking/resilio.nix
   ./services/networking/robustirc-bridge.nix
   ./services/networking/rosenpass.nix

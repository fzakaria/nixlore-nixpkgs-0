From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] nixos/tests/incron: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:28 +0000
Message-ID: <597674.patch.0c209088ac6c@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/0c209088ac6c79b6b1aacdb3bae9a9368543ef8a
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/incron.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/incron.nix b/nixos/tests/incron.nix
index dc368eb768af..134d31a05f89 100644
--- a/nixos/tests/incron.nix
+++ b/nixos/tests/incron.nix
@@ -1,8 +1,7 @@
-{ pkgs, lib, ... }:
+{ pkgs, ... }:
 
 {
   name = "incron";
-  meta.maintainers = [ lib.maintainers.aanderse ];
 
   nodes.machine =
     { ... }:

From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests/nuclear: add maintainer
Date: Thu, 21 May 2026 17:57:45 +0000
Message-ID: <522744.patch.1a29dc621191@nixpkgs.nixlore.dev>
In-Reply-To: <522744@nixpkgs.nixlore.dev>
References: <522744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522744/commits/1a29dc621191d21db373a04a6e89236db84be037
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nuclear.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/nuclear.nix b/nixos/tests/nuclear.nix
index 50eb7560a6ef..1cd7a340549b 100644
--- a/nixos/tests/nuclear.nix
+++ b/nixos/tests/nuclear.nix
@@ -1,6 +1,6 @@
-{ pkgs, ... }:
+{ pkgs, lib, ... }:
 {
-  meta.maintainers = [ ];
+  meta.maintainers = [ lib.maintainers.proteus ];
 
   name = "nuclear";
 

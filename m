From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] nixosTests.omnom: use package maintainers
Date: Thu, 24 Jul 2025 02:08:40 +0000
Message-ID: <427942.patch.1d47e296a0bf@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/1d47e296a0bf0d3eda303aba207928bc13b24d66
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/omnom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/omnom/default.nix b/nixos/tests/omnom/default.nix
index 95699f3a73a8..6f115037aca5 100644
--- a/nixos/tests/omnom/default.nix
+++ b/nixos/tests/omnom/default.nix
@@ -1,8 +1,8 @@
-{ config, lib, ... }:
+{ config, pkgs, ... }:
 {
   name = "Basic Omnom Test";
   meta = {
-    maintainers = lib.teams.ngi.members;
+    inherit (pkgs.omnom.meta) maintainers;
   };
 
   nodes = {

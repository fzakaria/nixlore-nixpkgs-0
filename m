From: "Mingyi BAO" <bmyjacks@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/chrony: update quotes in descriptions
Date: Tue, 09 Dec 2025 06:12:35 +0000
Message-ID: <469195.patch.5d9d6e777000@nixpkgs.nixlore.dev>
In-Reply-To: <469195@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195/commits/5d9d6e777000badc5ca1108492f27e959aea10e7
X-GitHub-Login: bmyjacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index fe8082126ba1..dba294ea57fd 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -107,8 +107,8 @@ in
         description = ''
           Set option for pool directives.
 
-          Default is the same as server option. Use `iburst` to rapidly poll on
-          startup. Use `offline` to prevent polling on startup.
+          Default is the same as server option. Use "iburst" to rapidly poll on
+          startup. Use "offline" to prevent polling on startup.
         '';
       };
 

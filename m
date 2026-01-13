From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/account-service-util: change 'format = "other"' to 'pyproject = false'
Date: Tue, 13 Jan 2026 23:32:11 +0000
Message-ID: <479863.patch.1f7e821b57b5@nixpkgs.nixlore.dev>
In-Reply-To: <479863@nixpkgs.nixlore.dev>
References: <479863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479863/commits/1f7e821b57b57e0ddcfd3ba3eecb8e912f5ec677
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/account-service-util.nix      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/account-service-util.nix b/nixos/modules/services/x11/display-managers/account-service-util.nix
index 46dbdbd4d1a4..0f4d1c0729ad 100644
--- a/nixos/modules/services/x11/display-managers/account-service-util.nix
+++ b/nixos/modules/services/x11/display-managers/account-service-util.nix
@@ -10,7 +10,7 @@
 python3.pkgs.buildPythonApplication {
   name = "set-session";
 
-  format = "other";
+  pyproject = false;
 
   src = ./set-session.py;
 

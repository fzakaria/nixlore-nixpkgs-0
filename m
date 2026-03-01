From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/vaultwarden: update comment, remove unused arg
Date: Sun, 01 Mar 2026 01:27:49 +0000
Message-ID: <495381.patch.f05f652af379@nixpkgs.nixlore.dev>
In-Reply-To: <495381@nixpkgs.nixlore.dev>
References: <495381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495381/commits/f05f652af3795adb5ce9a18de616d6fe76be8f47
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/vaultwarden.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
index 329ee3fdf963..cd799b1b19d4 100644
--- a/nixos/tests/vaultwarden.nix
+++ b/nixos/tests/vaultwarden.nix
@@ -83,7 +83,7 @@ let
 
               wait.until_not(EC.title_contains("Join organization"))
 
-              # NOTE: When testing this locally, the extensions must not be installed, otherwise this screen does not appear
+              # NOTE: When testing this locally, the Bitwarden browser extension must not be installed, otherwise this screen does not appear
               click_when_unobstructed((By.XPATH, "//button[contains(., 'Add it later')]"))
 
               click_when_unobstructed((By.XPATH, "//a[contains(., 'Skip to web app')]"))
@@ -198,7 +198,6 @@ let
             {
               nodes,
               pkgs,
-              config,
               ...
             }:
             {

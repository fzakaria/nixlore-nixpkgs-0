From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] nixos/radicle-native-ci: add radicle team as maintainer
Date: Mon, 30 Mar 2026 18:07:17 +0000
Message-ID: <505062.patch.2f002ad74061@nixpkgs.nixlore.dev>
In-Reply-To: <505062@nixpkgs.nixlore.dev>
References: <505062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505062/commits/2f002ad74061b5043902e7ab8a5b4bd3865b09a8
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03b0dea5b0b9f8840d78e2adccf6a58da4d22e82)
---
 .../services/continuous-integration/radicle/adapters/native.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
index 8e2a19f447d6..3cbc191a96d6 100644
--- a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
+++ b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
@@ -15,7 +15,7 @@ let
 in
 
 {
-  meta.maintainers = with lib.maintainers; [ defelo ];
+  meta.teams = [ lib.teams.radicle ];
 
   options.services.radicle.ci.adapters.native = {
     instances = lib.mkOption {

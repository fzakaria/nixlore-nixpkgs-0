From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] phpinsights: fix homepage
Date: Fri, 25 Sep 2026 22:33:59 +0000
Message-ID: <566990.patch.0cb848ed955e@nixpkgs.nixlore.dev>
In-Reply-To: <566990@nixpkgs.nixlore.dev>
References: <566990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566990/commits/0cb848ed955e22f79ccaf87870d730c0f6201771
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpinsights/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/phpinsights/default.nix b/pkgs/development/php-packages/phpinsights/default.nix
index 686ffc0ae3a2..5b10af685cf6 100644
--- a/pkgs/development/php-packages/phpinsights/default.nix
+++ b/pkgs/development/php-packages/phpinsights/default.nix
@@ -27,7 +27,7 @@ php.buildComposerProject2 (finalAttrs: {
   meta = {
     changelog = "https://github.com/nunomaduro/phpinsights/releases/tag/v${finalAttrs.version}";
     description = "Instant PHP quality checks from your console";
-    homepage = "https://phpinsights.com/";
+    homepage = "https://github.com/nunomaduro/phpinsights";
     license = lib.licenses.mit;
     mainProgram = "phpinsights";
     teams = [ lib.teams.php ];

From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meta-maintainers: feat internal
Date: Thu, 22 Jan 2026 18:15:25 +0000
Message-ID: <482766.patch.6623abf449ca@nixpkgs.nixlore.dev>
In-Reply-To: <482766@nixpkgs.nixlore.dev>
References: <482766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482766/commits/6623abf449ca65c56ca6834961df265a1c7d0ab3
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FIXES: https://github.com/nix-community/home-manager/issues/7935
---
 modules/generic/meta-maintainers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/modules/generic/meta-maintainers.nix b/modules/generic/meta-maintainers.nix
index fb66174cf621..068fbdcd8d3a 100644
--- a/modules/generic/meta-maintainers.nix
+++ b/modules/generic/meta-maintainers.nix
@@ -45,6 +45,7 @@ in
     meta = {
       maintainers = mkOption {
         type = listOfMaintainers;
+        internal = true;
         default = [ ];
         example = lib.literalExpression ''[ lib.maintainers.alice lib.maintainers.bob ]'';
         description = ''

From: "Micha Ober" <git@ober-mail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] strichliste: enable strict validation of composer.json
Date: Tue, 02 Jun 2026 15:03:41 +0000
Message-ID: <527170.patch.2fec1f1b4d30@nixpkgs.nixlore.dev>
In-Reply-To: <527170@nixpkgs.nixlore.dev>
References: <527170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527170/commits/2fec1f1b4d3094afc0b0a221d54abc4e91f920e8
X-GitHub-Login: m-ober
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strichliste/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/st/strichliste/package.nix b/pkgs/by-name/st/strichliste/package.nix
index f81fceed7452..ca9221531e91 100644
--- a/pkgs/by-name/st/strichliste/package.nix
+++ b/pkgs/by-name/st/strichliste/package.nix
@@ -21,7 +21,7 @@ php.buildComposerProject2 (finalAttrs: {
   vendorHash = "sha256-PLq+XiZIJyyzVq+87timGO/jbPB4ZYQqSZilZMIE4Cw=";
   composerNoDev = true;
   composerNoPlugins = false;
-  composerStrictValidation = false;
+  composerStrictValidation = true;
 
   postPatch = ''
     substituteInPlace config/services.yaml \

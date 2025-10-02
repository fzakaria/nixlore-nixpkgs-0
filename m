From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] version-cli: switch rev -> tag
Date: Thu, 02 Oct 2025 12:02:08 +0000
Message-ID: <447980.patch.37eac107349d@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/37eac107349d33a88cf09adb300de1dadbdda390
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
index ccb29bae5045..a9ab645868f3 100644
--- a/pkgs/by-name/ve/version-cli/package.nix
+++ b/pkgs/by-name/ve/version-cli/package.nix
@@ -11,7 +11,7 @@ buildGoModule (finalAttrs: {
   src = fetchFromGitHub {
     owner = "asciimoth";
     repo = "version";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-TOmShw4nRyTWv2F0/p9X5WHjLSUz/dYCkp6/+NrILGo=";
   };
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regex-tui: 0.2.0 -> 0.6.0
Date: Fri, 21 Nov 2025 04:13:09 +0000
Message-ID: <463635.patch.785d88f093c7@nixpkgs.nixlore.dev>
In-Reply-To: <463635@nixpkgs.nixlore.dev>
References: <463635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463635/commits/785d88f093c7d8a45aa8fba7607ce6c5cb4e7298
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regex-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regex-tui/package.nix b/pkgs/by-name/re/regex-tui/package.nix
index e05f892497d3..db62fcdeecd5 100644
--- a/pkgs/by-name/re/regex-tui/package.nix
+++ b/pkgs/by-name/re/regex-tui/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "regex-tui";
-  version = "0.2.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vitor-mariano";
     repo = "regex-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iBlvgFEjfyVL5kfI02UZ+gCLLSNMQte5xU9kcNby4GU=";
+    hash = "sha256-69bchXYcak1uYlAAjO14ejUMkTtkSc+8RhOjvMUJUQg=";
   };
 
-  vendorHash = "sha256-eYeMY+XYHgeFF18lKXhvJV7Xp2U/1afVETbJgaMJ7t8=";
+  vendorHash = "sha256-roio+b3SLO36owTXkPazYwzWF9aWjiaUhggjm6S70Jw=";
 
   ldflags = [
     "-s"

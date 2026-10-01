From: "Oliver Davies" <oliver@oliverdavies.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminus: init at 4.3.3
Date: Thu, 01 Oct 2026 13:36:38 +0000
Message-ID: <569031.patch.9c2f66c4b0a2@nixpkgs.nixlore.dev>
In-Reply-To: <569031@nixpkgs.nixlore.dev>
References: <569031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569031/commits/9c2f66c4b0a23e3f5ae03b1ecb45e18e801fd70e
X-GitHub-Login: opdavies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terminus/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/terminus/package.nix b/pkgs/by-name/te/terminus/package.nix
index 99ab14ae183e..aeb17352c027 100644
--- a/pkgs/by-name/te/terminus/package.nix
+++ b/pkgs/by-name/te/terminus/package.nix
@@ -19,13 +19,22 @@ php.buildComposerProject2 (finalAttrs: {
   vendorHash = "sha256-rMzUiL3UO2RYZ8Rzu5war6iIBwdGBV+BvM75ygrRJHA=";
 
   meta = {
+    changelog = "https://github.com/pantheon-systems/terminus/releases/tag/${finalAttrs.version}";
     description = "Standalone utility for performing operations on the Pantheon Platform";
     homepage = "https://github.com/pantheon-systems/terminus";
     license = lib.licenses.mit;
+    longDescription = ''
+      Terminus is a command-line interface that exposes site information and
+      controls for sites hosted on Pantheon. It enables scripting
+      common operations, managing sites, environments, users and
+      organizations, and running Drush or WP-CLI commands remotely or in
+      local SFTP environments.
+    '';
     maintainers = with lib.maintainers; [
       OulipianSummer
+      opdavies
     ];
     platforms = php.meta.platforms;
     mainProgram = "terminus";
   };
-})
+})
\ No newline at end of file

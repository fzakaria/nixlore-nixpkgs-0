From: "Roman" <roman@lerchster.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] proton-cli: update description and homepage
Date: Sun, 16 Aug 2026 23:25:08 +0000
Message-ID: <553470.patch.d8aad67d985c@nixpkgs.nixlore.dev>
In-Reply-To: <553470@nixpkgs.nixlore.dev>
References: <553470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553470/commits/d8aad67d985c61dc00ff061d768160f38306384d
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The description leads with what the program is for and ends on the
property that sets it apart, in the one-sentence form the manual asks
for. The homepage is the documentation site upstream publishes.

Assisted-by: pi 0.85.0 (Anthropic claude-opus-5)
---
 pkgs/by-name/pr/proton-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-cli/package.nix b/pkgs/by-name/pr/proton-cli/package.nix
index 4b6263730d4c..45a75258caa9 100644
--- a/pkgs/by-name/pr/proton-cli/package.nix
+++ b/pkgs/by-name/pr/proton-cli/package.nix
@@ -52,8 +52,8 @@ buildGoModule (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Unofficial command-line client for the Proton suite (Mail, Drive, Calendar, Contacts, Pass)";
-    homepage = "https://github.com/roman-16/proton-cli";
+    description = "CLI for Proton Mail, Drive, Calendar, Pass and Contacts, end-to-end encrypted";
+    homepage = "https://proton-cli.lerchster.dev/";
     changelog = "https://github.com/roman-16/proton-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "proton";

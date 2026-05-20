From: "Alexandre Badez" <alexandre.badez@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gemini-cli: deprecated
Date: Wed, 20 May 2026 13:13:33 +0000
Message-ID: <522229.patch.3bb387b3b759@nixpkgs.nixlore.dev>
In-Reply-To: <522229@nixpkgs.nixlore.dev>
References: <522229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522229/commits/3bb387b3b759799fe61c1af45247cdb3bd21f9a5
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 6018b6f928fb..91efae805c4a 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -108,11 +108,11 @@ buildNpmPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "AI agent that brings the power of Gemini directly into your terminal";
+    description = "(deprecated) AI agent that brings the power of Gemini directly into your terminal";
     homepage = "https://github.com/google-gemini/gemini-cli";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
-    knownVulnerabilities = [ "gemini-cli will be deprecated and removed in a future release." ];
+    knownVulnerabilities = [ "gemini-cli is deprecated as of 2026-06-18" ];
     maintainers = with lib.maintainers; [
       brantes
       xiaoxiangmoe

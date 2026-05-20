From: "Alexandre Badez" <alexandre.badez@airbus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gemini-cli: add warning
Date: Wed, 20 May 2026 13:13:32 +0000
Message-ID: <522229.patch.4e12afb3b84d@nixpkgs.nixlore.dev>
In-Reply-To: <522229@nixpkgs.nixlore.dev>
References: <522229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522229/commits/4e12afb3b84d4f943df8e9a42672d3ef9fd12ced
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemini-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index a9e4fff504e9..6018b6f928fb 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -112,6 +112,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://github.com/google-gemini/gemini-cli";
     license = lib.licenses.asl20;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    knownVulnerabilities = [ "gemini-cli will be deprecated and removed in a future release." ];
     maintainers = with lib.maintainers; [
       brantes
       xiaoxiangmoe

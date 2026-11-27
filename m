From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] koboldcpp: keep API docs when KoboldAI Lite is disabled
Date: Fri, 27 Nov 2026 21:00:48 +0000
Message-ID: <594339.patch.dc04254012ba@nixpkgs.nixlore.dev>
In-Reply-To: <594339@nixpkgs.nixlore.dev>
References: <594339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594339/commits/dc04254012ba35e68e37aa8b9c112129f34a600e
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 0c06054d4797..0c51ba8901c8 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -352,7 +352,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     '')
 
     (lib.optionalString (!koboldLiteSupport) ''
-      rm "$installDir/embd_res/kcpp_docs.embd"
       rm "$installDir/embd_res/klite.embd"
     '')
 

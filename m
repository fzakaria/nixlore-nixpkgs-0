From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octorus: add meta.changelog
Date: Wed, 11 Feb 2026 15:43:55 +0000
Message-ID: <489447.patch.2add28fc34f1@nixpkgs.nixlore.dev>
In-Reply-To: <489447@nixpkgs.nixlore.dev>
References: <489447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489447/commits/2add28fc34f186d8dfdddd021c9fa426a3ee9c9d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/oc/octorus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
index 3f9d1cfb41a7..f468ceeed8af 100644
--- a/pkgs/by-name/oc/octorus/package.nix
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -23,6 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "TUI PR review tool for GitHub";
     homepage = "https://github.com/ushironoko/octorus";
+    changelog = "https://github.com/ushironoko/octorus/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       matthiasbeyer

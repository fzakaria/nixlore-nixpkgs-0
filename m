From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aqua: update meta.changelog
Date: Tue, 28 Jul 2026 04:24:16 +0000
Message-ID: <546548.patch.f67904d072cb@nixpkgs.nixlore.dev>
In-Reply-To: <546548@nixpkgs.nixlore.dev>
References: <546548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546548/commits/f67904d072cb674c1aa62f0a2da5bb8a219a2631
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aq/aqua/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aq/aqua/package.nix b/pkgs/by-name/aq/aqua/package.nix
index 5df411d006e6..6b9e3ece9408 100644
--- a/pkgs/by-name/aq/aqua/package.nix
+++ b/pkgs/by-name/aq/aqua/package.nix
@@ -57,7 +57,7 @@ buildGoModule (finalAttrs: {
     inherit mainProgram;
     description = "Declarative CLI version manager";
     homepage = "https://github.com/aquaproj/aqua";
-    changelog = "https://github.com/aquaproj/aqua/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/aquaproj/aqua/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ paveg ];
     platforms = lib.platforms.unix;

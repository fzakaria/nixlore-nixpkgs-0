From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gh: use src.tag for meta.changelog
Date: Wed, 21 Oct 2026 02:02:04 +0000
Message-ID: <576643.patch.b28c92fe83e0@nixpkgs.nixlore.dev>
In-Reply-To: <576643@nixpkgs.nixlore.dev>
References: <576643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576643/commits/b28c92fe83e0c4591d4e6a00c26dc14e673047d9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6cce0807744eed2cc3038a1733314e82ffc17502)
---
 pkgs/by-name/gh/gh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index b8b264301a78..2774bd8ce128 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -93,7 +93,7 @@ buildGo127Module (finalAttrs: {
     description = "GitHub CLI tool";
     homepage = "https://cli.github.com/";
     downloadPage = "https://github.com/cli/cli";
-    changelog = "https://github.com/cli/cli/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cli/cli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     mainProgram = "gh";
     maintainers = with lib.maintainers; [

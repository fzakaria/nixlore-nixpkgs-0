From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] gh: use src.tag for meta.changelog
Date: Sun, 27 Sep 2026 11:33:10 +0000
Message-ID: <567443.patch.6cce0807744e@nixpkgs.nixlore.dev>
In-Reply-To: <567443@nixpkgs.nixlore.dev>
References: <567443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567443/commits/6cce0807744eed2cc3038a1733314e82ffc17502
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

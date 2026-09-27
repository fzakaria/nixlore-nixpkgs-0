From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gh: specify meta.downloadPage
Date: Sun, 27 Sep 2026 11:33:09 +0000
Message-ID: <567443.patch.37aae751b08d@nixpkgs.nixlore.dev>
In-Reply-To: <567443@nixpkgs.nixlore.dev>
References: <567443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567443/commits/37aae751b08d196eaf335865e8a9106a1aac18df
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index 078d2c436f6e..b8b264301a78 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -92,6 +92,7 @@ buildGo127Module (finalAttrs: {
   meta = {
     description = "GitHub CLI tool";
     homepage = "https://cli.github.com/";
+    downloadPage = "https://github.com/cli/cli";
     changelog = "https://github.com/cli/cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "gh";

From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gh: specify meta.downloadPage
Date: Wed, 21 Oct 2026 02:02:03 +0000
Message-ID: <576643.patch.91759b4ba85f@nixpkgs.nixlore.dev>
In-Reply-To: <576643@nixpkgs.nixlore.dev>
References: <576643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576643/commits/91759b4ba85fc1a7b31469e639c756e251bd9121
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 37aae751b08d196eaf335865e8a9106a1aac18df)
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

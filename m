From: "Danny Breyfogle" <27653146+dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: remove dbreyfogle as maintainer
Date: Sun, 12 Jul 2026 16:23:20 +0000
Message-ID: <541095.patch.eaca87611000@nixpkgs.nixlore.dev>
In-Reply-To: <541095@nixpkgs.nixlore.dev>
References: <541095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541095/commits/eaca87611000e7b626f8fa13997faed34110f7ba
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index b71c9fd72969..7bf30b233a2a 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -83,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/github/copilot-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
-      dbreyfogle
       me-and
     ];
     mainProgram = "copilot";

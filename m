From: "aberter0x3f" <50034950+aberter0x3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] project-lemonlime: fix license
Date: Thu, 17 Jul 2025 10:45:45 +0000
Message-ID: <426060.patch.4851a7abfab6@nixpkgs.nixlore.dev>
In-Reply-To: <426060@nixpkgs.nixlore.dev>
References: <426060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426060/commits/4851a7abfab686ac93e432aa397386fae43d3a5b
X-GitHub-Login: aberter0x3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/project-lemonlime/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/project-lemonlime/package.nix b/pkgs/by-name/pr/project-lemonlime/package.nix
index dd741cf9110b..355b353c31e6 100644
--- a/pkgs/by-name/pr/project-lemonlime/package.nix
+++ b/pkgs/by-name/pr/project-lemonlime/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight evaluation system based on Lemon + LemonPlus for OI competitions";
     homepage = "https://github.com/Project-LemonLime/Project_LemonLime";
     changelog = "https://github.com/Project-LemonLime/Project_LemonLime/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       sigmanificient
       bot-wxt1221

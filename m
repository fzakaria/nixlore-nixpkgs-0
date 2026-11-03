From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] lazygit: add ddogfoodd to maintainers
Date: Tue, 03 Nov 2026 19:01:16 +0000
Message-ID: <582794.patch.a778e69bf20f@nixpkgs.nixlore.dev>
In-Reply-To: <582794@nixpkgs.nixlore.dev>
References: <582794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582794/commits/a778e69bf20fc4fb247e89ac02b431cb4885cfb1
X-GitHub-Login: eduhoribe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f09aa3108d9286bf75de87ba050220b50f9a85b)
---
 pkgs/by-name/la/lazygit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index 6e253cbb9cbb..49d3dffaf64d 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -42,6 +42,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      ddogfoodd
       equirosa
       khaneliman
       starsep

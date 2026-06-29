From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: remove myself from maintainers
Date: Mon, 29 Jun 2026 14:32:54 +0000
Message-ID: <536685.patch.50d5ba20a7dc@nixpkgs.nixlore.dev>
In-Reply-To: <536685@nixpkgs.nixlore.dev>
References: <536685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536685/commits/50d5ba20a7dccd884bd354978c4bf05f9350a1b2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index 1ccc339a2409..cd229d837413 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -24,7 +24,6 @@ let
     maintainers = with lib.maintainers; [
       mmahut
       prince213
-      teutat3s
     ];
     platforms = [
       "x86_64-darwin"

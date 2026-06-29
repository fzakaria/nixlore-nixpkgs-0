From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: remove myself from maintainers
Date: Mon, 29 Jun 2026 21:21:39 +0000
Message-ID: <536814.patch.77786c323c03@nixpkgs.nixlore.dev>
In-Reply-To: <536814@nixpkgs.nixlore.dev>
References: <536814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536814/commits/77786c323c033e23e8bcd5e6086aee3f7ae42a51
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50d5ba20a7dccd884bd354978c4bf05f9350a1b2)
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

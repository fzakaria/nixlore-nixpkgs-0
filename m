From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slack: add tallesCoelho as maintainer
Date: Fri, 23 Oct 2026 17:54:52 +0000
Message-ID: <577966.patch.a5b671516e91@nixpkgs.nixlore.dev>
In-Reply-To: <577966@nixpkgs.nixlore.dev>
References: <577966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577966/commits/a5b671516e91861bfb4a97d4267e0c7be490c823
X-GitHub-Login: tallesCoelho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index bdd7cad8659e..85522c8b60df 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -24,6 +24,7 @@ let
     maintainers = with lib.maintainers; [
       mmahut
       prince213
+      tallesCoelho
     ];
     platforms = [
       "x86_64-linux"

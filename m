From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] garage: remove adamcstephens as maintainer
Date: Thu, 10 Sep 2026 01:35:17 +0000
Message-ID: <561779.patch.98154bcde313@nixpkgs.nixlore.dev>
In-Reply-To: <561779@nixpkgs.nixlore.dev>
References: <561779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561779/commits/98154bcde31381b4a815da86b2f9d577e96dab1a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/garage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
index 12ce3e3c5353..0ba62667e39c 100644
--- a/pkgs/tools/filesystems/garage/default.nix
+++ b/pkgs/tools/filesystems/garage/default.nix
@@ -94,7 +94,6 @@ let
         homepage = "https://garagehq.deuxfleurs.fr";
         license = lib.licenses.agpl3Only;
         maintainers = with lib.maintainers; [
-          adamcstephens
           nickcao
           _0x4A6F
           teutat3s

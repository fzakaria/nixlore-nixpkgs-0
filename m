From: =?utf-8?q?Adrian_Sad=C5=82ocha?= <adrian@sadlocha.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior2: add Necior to maintainers
Date: Sat, 13 Sep 2025 21:48:37 +0000
Message-ID: <442743.patch.e01473b65d80@nixpkgs.nixlore.dev>
In-Reply-To: <442743@nixpkgs.nixlore.dev>
References: <442743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442743/commits/e01473b65d80497b62abc9b05268420f32faea33
X-GitHub-Login: Necior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/taskwarrior2/package.nix b/pkgs/by-name/ta/taskwarrior2/package.nix
index db6eed2e2081..7cfe1b650b40 100644
--- a/pkgs/by-name/ta/taskwarrior2/package.nix
+++ b/pkgs/by-name/ta/taskwarrior2/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       marcweber
       oxalica
+      Necior
     ];
     mainProgram = "task";
     platforms = platforms.unix;

From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mozc: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:47 +0000
Message-ID: <545398.patch.dfc7c9725355@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/dfc7c972535574f6d8f9d88d55e377d7dfbc2f75
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index a3552d301d0c..a5d6cb619bc9 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -135,6 +135,7 @@ buildBazelPackage rec {
     description = "Japanese input method from Google";
     mainProgram = "mozc_emacs_helper";
     homepage = "https://github.com/google/mozc";
+    changelog = "https://github.com/google/mozc/releases/tag/${version}";
     license = lib.licenses.free;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [

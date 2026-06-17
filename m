From: "74k1" <git.t@betsumei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sure: add 74k1 to maintainers
Date: Wed, 17 Jun 2026 08:20:42 +0000
Message-ID: <532577.patch.221e00b9e248@nixpkgs.nixlore.dev>
In-Reply-To: <532577@nixpkgs.nixlore.dev>
References: <532577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532577/commits/221e00b9e248dc72b81338a37c963a969778b8ef
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sure/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/sure/package.nix b/pkgs/by-name/su/sure/package.nix
index 0aafb55ad92c..70e905cf92f3 100644
--- a/pkgs/by-name/su/sure/package.nix
+++ b/pkgs/by-name/su/sure/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sure.am/";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
+      _74k1
       pjrm
     ];
     platforms = lib.platforms.linux;

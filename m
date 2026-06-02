From: "Vilem Liepelt" <17603372+buggymcbugfix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] urweb: add buggymcbugfix as maintainer
Date: Tue, 02 Jun 2026 09:54:02 +0000
Message-ID: <527070.patch.3a1f2d4f837d@nixpkgs.nixlore.dev>
In-Reply-To: <527070@nixpkgs.nixlore.dev>
References: <527070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527070/commits/3a1f2d4f837d375be39d572f2a17ca407bf85c15
X-GitHub-Login: buggymcbugfix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urweb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ur/urweb/package.nix b/pkgs/by-name/ur/urweb/package.nix
index 9b7274bb326a..445c01cec8f0 100644
--- a/pkgs/by-name/ur/urweb/package.nix
+++ b/pkgs/by-name/ur/urweb/package.nix
@@ -76,6 +76,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = [
+      lib.maintainers.buggymcbugfix
       lib.maintainers.thoughtpolice
       lib.maintainers.sheganinans
     ];

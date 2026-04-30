From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mercurial: update changelog
Date: Thu, 30 Apr 2026 01:49:25 +0000
Message-ID: <514921.patch.f6798c46c69c@nixpkgs.nixlore.dev>
In-Reply-To: <514921@nixpkgs.nixlore.dev>
References: <514921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514921/commits/f6798c46c69c75f0a3074890c7bc72c9cf5b31b5
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 3ac5b2529b12..2d926b08e48a 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -125,7 +125,7 @@ let
       description = "Fast, lightweight SCM system for very large distributed projects";
       homepage = "https://www.mercurial-scm.org";
       downloadPage = "https://www.mercurial-scm.org/release/";
-      changelog = "https://wiki.mercurial-scm.org/Release${lib.versions.majorMinor version}";
+      changelog = "https://mercurial-scm.org/relnotes/7.1";
       license = lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
         lukegb

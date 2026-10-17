From: "ByteZ1337" <42820438+ByteZ1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] git-credential-manager: add creepycode to maintainers
Date: Sat, 17 Oct 2026 12:39:42 +0000
Message-ID: <575233.patch.3580da94ce68@nixpkgs.nixlore.dev>
In-Reply-To: <575233@nixpkgs.nixlore.dev>
References: <575233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575233/commits/3580da94ce68acf8c5316575f7b44d08876c59e7
X-GitHub-Login: ByteZ1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-manager/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-credential-manager/package.nix b/pkgs/by-name/gi/git-credential-manager/package.nix
index d6c3cb8a5761..c865a763afc6 100644
--- a/pkgs/by-name/gi/git-credential-manager/package.nix
+++ b/pkgs/by-name/gi/git-credential-manager/package.nix
@@ -118,7 +118,10 @@ buildDotnetModule rec {
     homepage = "https://github.com/git-ecosystem/git-credential-manager";
     license = [ lib.licenses.mit ] ++ lib.optional withMsalBrokerSupport lib.licenses.unfree;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ _999eagle ];
+    maintainers = with lib.maintainers; [
+      _999eagle
+      creepycode
+    ];
     longDescription = ''
       git-credential-manager is a secure, cross-platform Git credential storage with authentication to GitHub, Azure Repos, and other popular Git hosting services.
 

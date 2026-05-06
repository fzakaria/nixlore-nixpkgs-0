From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] filebench: adopt, update homepage
Date: Wed, 06 May 2026 05:18:52 +0000
Message-ID: <517140.patch.3005598a5be6@nixpkgs.nixlore.dev>
In-Reply-To: <517140@nixpkgs.nixlore.dev>
References: <517140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517140/commits/3005598a5be6e7133b9e974eb438901bf1859645
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebench/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/filebench/package.nix b/pkgs/by-name/fi/filebench/package.nix
index aaeb6cc49f4b..aceb41e77b8c 100644
--- a/pkgs/by-name/fi/filebench/package.nix
+++ b/pkgs/by-name/fi/filebench/package.nix
@@ -36,9 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "File system and storage benchmark that can generate both micro and macro workloads";
-    homepage = "https://sourceforge.net/projects/filebench/";
+    homepage = "https://github.com/filebench/filebench";
     license = lib.licenses.cddl;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.ryand56 ];
     platforms = lib.platforms.linux;
     mainProgram = "filebench";
   };

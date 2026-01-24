From: "zhaochanglong" <changlong.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add itsmyowninvention
Date: Sat, 24 Jan 2026 14:33:00 +0000
Message-ID: <483375.patch.1ae6d8778737@nixpkgs.nixlore.dev>
In-Reply-To: <483375@nixpkgs.nixlore.dev>
References: <483375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483375/commits/1ae6d8778737eac3098f4aca1cfecdc6fb907ba7
X-GitHub-Login: itsmyowninvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             | 6 ++++++
 pkgs/by-name/on/onscripter-yuri/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9698ff3655e..e2b5d9430b17 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11389,6 +11389,12 @@
     email = "itepastra@gmail.com";
     keys = [ { fingerprint = "E681 4CAF 06AE B076 D55D  3E32 A16C DCBF 1472 541F"; } ];
   };
+  itsmyowninvention = {
+    email = "changlong.zhao@outlook.com";
+    github = "itsmyowninvention";
+    githubId = 89126591;
+    name = "itsmyowninvention";
+  };
   itsvic-dev = {
     email = "contact@itsvic.dev";
     name = "Victor B.";
diff --git a/pkgs/by-name/on/onscripter-yuri/package.nix b/pkgs/by-name/on/onscripter-yuri/package.nix
index 06828be296a3..65c8ff19963c 100644
--- a/pkgs/by-name/on/onscripter-yuri/package.nix
+++ b/pkgs/by-name/on/onscripter-yuri/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     description = "An enhancement ONScripter project porting to many platforms, especially web";
     homepage = "https://github.com/YuriSizuku/OnscripterYuri";
     license = licenses.gpl2Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ itsmyowninvention ];
     platforms = platforms.linux;
   };
 }

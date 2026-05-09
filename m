From: "typechecks" <282957152+typechecks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anitui: add __structuredAttrs, fix maintainer email and sort order
Date: Sat, 09 May 2026 17:17:47 +0000
Message-ID: <518442.patch.c6b384857578@nixpkgs.nixlore.dev>
In-Reply-To: <518442@nixpkgs.nixlore.dev>
References: <518442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518442/commits/c6b384857578fa6e288eae8acff0143822ec6749
X-GitHub-Login: typechecks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 11 +++++------
 pkgs/by-name/an/anitui/package.nix |  2 ++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e6fad7d0364..cdc40a8eb8a5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28401,6 +28401,11 @@
     githubId = 3742502;
     name = "Oscar Molnar";
   };
+  typechecks = {
+    github = "typechecks";
+    githubId = 282957152;
+    name = "typechecks";
+  };
   typedrat = {
     name = "Alexis Williams";
     email = "alexis@typedr.at";
@@ -28414,12 +28419,6 @@
     githubId = 1983821;
     name = "Eric Wolf";
   };
-  typechecks = {
-    email = "282957152+typechecks@users.noreply.github.com";
-    github = "typechecks";
-    githubId = 282957152;
-    name = "typechecks";
-  };
   u2x1 = {
     email = "u2x1@outlook.com";
     github = "u2x1";
diff --git a/pkgs/by-name/an/anitui/package.nix b/pkgs/by-name/an/anitui/package.nix
index f264080fb3a5..9aaa0b01cfac 100644
--- a/pkgs/by-name/an/anitui/package.nix
+++ b/pkgs/by-name/an/anitui/package.nix
@@ -8,6 +8,8 @@ buildGoModule (finalAttrs: {
   pname = "anitui";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "typechecks";
     repo = "anitui";

From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: remove daneads
Date: Wed, 28 Oct 2026 09:36:37 +0000
Message-ID: <579984.patch.b8154c7e783e@nixpkgs.nixlore.dev>
In-Reply-To: <579984@nixpkgs.nixlore.dev>
References: <579984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579984/commits/b8154c7e783e545f8eb809901da71afe38b9c256
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/applications/audio/mopidy/podcast.nix | 4 +---
 2 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cf04d826b0e0..09a576f9a1b8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6422,12 +6422,6 @@
     githubId = 990767;
     name = "Daniel Olsen";
   };
-  daneads = {
-    email = "me@daneads.com";
-    github = "daneads";
-    githubId = 24708079;
-    name = "Dan Eads";
-  };
   daneov = {
     github = "daneov";
     githubId = 7900887;
diff --git a/pkgs/applications/audio/mopidy/podcast.nix b/pkgs/applications/audio/mopidy/podcast.nix
index 26452f95c585..7c0ef7e2fbc5 100644
--- a/pkgs/applications/audio/mopidy/podcast.nix
+++ b/pkgs/applications/audio/mopidy/podcast.nix
@@ -36,8 +36,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/tkem/mopidy-podcast";
     description = "Mopidy extension for browsing and playing podcasts";
     license = lib.licenses.asl20;
-    maintainers = [
-      lib.maintainers.daneads
-    ];
+    maintainers = [ ];
   };
 })

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] maintainers: drop zokrezyl
Date: Tue, 25 Nov 2025 18:48:18 +0000
Message-ID: <465018.patch.4607a3a8abc9@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/4607a3a8abc95600cb248c54783abf3a3e86d059
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2019.
---
 maintainers/maintainer-list.nix   | 6 ------
 pkgs/by-name/um/umoci/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b67692ffdadd..1c1b910d1dfa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29368,12 +29368,6 @@
     githubId = 6067895;
     name = "Al Zohali";
   };
-  zokrezyl = {
-    email = "zokrezyl@gmail.com";
-    github = "zokrezyl";
-    githubId = 51886259;
-    name = "Zokre Zyl";
-  };
   zookatron = {
     email = "tim@zookatron.com";
     github = "zookatron";
diff --git a/pkgs/by-name/um/umoci/package.nix b/pkgs/by-name/um/umoci/package.nix
index 7582019c9297..c6fe63b520ab 100644
--- a/pkgs/by-name/um/umoci/package.nix
+++ b/pkgs/by-name/um/umoci/package.nix
@@ -41,7 +41,6 @@ buildGoModule rec {
     description = "Modifies Open Container images";
     homepage = "https://umo.ci";
     license = licenses.asl20;
-    maintainers = with maintainers; [ zokrezyl ];
     mainProgram = "umoci";
   };
 }

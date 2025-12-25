From: "Yusuf Raji" <raji.yusuf234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add yusufraji
Date: Thu, 25 Dec 2025 20:06:10 +0000
Message-ID: <474186.patch.0a7f66d9d4ca@nixpkgs.nixlore.dev>
In-Reply-To: <474186@nixpkgs.nixlore.dev>
References: <474186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474186/commits/0a7f66d9d4ca61edc12d4b5f54ddf8f903ad232b
X-GitHub-Login: yusufraji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/by-name/fc/fcast-client/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3ca955a9840..151a65c6d954 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29119,6 +29119,12 @@
     githubId = 37774475;
     name = "Yusuf Duran";
   };
+  yusufraji = {
+    name = "Yusuf Raji";
+    github = "yusufraji";
+    githubId = 22890520;
+    matrix = "@yusufraji49:matrix.org";
+  };
   yvan-sraka = {
     email = "yvan@sraka.xyz";
     github = "yvan-sraka";
diff --git a/pkgs/by-name/fc/fcast-client/package.nix b/pkgs/by-name/fc/fcast-client/package.nix
index c6c6084b655f..c43a06f76ef6 100644
--- a/pkgs/by-name/fc/fcast-client/package.nix
+++ b/pkgs/by-name/fc/fcast-client/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
       receiver devices or integrate the FCast protocol into their own apps.
     '';
     mainProgram = "fcast";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ yusufraji ];
     platforms = lib.platforms.linux;
   };
 }

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convertwithmoss: 20.3.0 -> 21.0.0
Date: Mon, 30 Nov 2026 23:38:55 +0000
Message-ID: <595854.patch.5e468f602f35@nixpkgs.nixlore.dev>
In-Reply-To: <595854@nixpkgs.nixlore.dev>
References: <595854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595854/commits/5e468f602f3531f9a41579099be438aa5783947c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertwithmoss/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/convertwithmoss/package.nix b/pkgs/by-name/co/convertwithmoss/package.nix
index ecc0ba80c96b..412441849fc3 100644
--- a/pkgs/by-name/co/convertwithmoss/package.nix
+++ b/pkgs/by-name/co/convertwithmoss/package.nix
@@ -14,16 +14,16 @@
 }:
 maven.buildMavenPackage rec {
   pname = "convertwithmoss";
-  version = "20.3.0";
+  version = "21.0.0";
 
   src = fetchFromGitHub {
     owner = "git-moss";
     repo = "ConvertWithMoss";
     tag = version;
-    hash = "sha256-aPHFxpmCA7SuJhaMKHzx3KotgfCOUd9VJii12wuN8ew=";
+    hash = "sha256-HfZSE5scIdzF0rIUaNpo+o2zTQCgEHisLv95pz/kLsU=";
   };
 
-  mvnHash = "sha256-oXvTOd5/OmCEICglPkY4NLX/TI18L9PC9SXoEr08ueM=";
+  mvnHash = "sha256-Qo6bww4ZzqmntMQDo2jJGnGZ9pfvjq48Yv7phi3TCCs=";
   mvnJdk = jdk25;
 
   # date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli-minimal: 8.4.0.16527 -> 8.5.0.16571
Date: Wed, 25 Nov 2026 02:29:10 +0000
Message-ID: <592788.patch.cd17a8cb5453@nixpkgs.nixlore.dev>
In-Reply-To: <592788@nixpkgs.nixlore.dev>
References: <592788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592788/commits/cd17a8cb545329f1753aeef979e34218b3df1aeb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index c768ddfb493a..aeca2c1ac844 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -11,16 +11,16 @@
 
 maven.buildMavenPackage rec {
   pname = "sonar-scanner-cli";
-  version = "8.4.0.16527";
+  version = "8.5.0.16571";
 
   src = fetchFromGitHub {
     owner = "SonarSource";
     repo = "sonar-scanner-cli";
     tag = version;
-    hash = "sha256-jdBI4SrKHvi/d+xB/4CgnorrXYzRSkgiBqEP+s6sHro=";
+    hash = "sha256-sVaw5DbUI5EzNL5I4zWCHR7KFJIcbf6+6ca0cqIJDRk=";
   };
 
-  mvnHash = "sha256-gfG4fH5TnsxviLlbqCX2m0LycPU+VxchkswxAOT215s=";
+  mvnHash = "sha256-Sz3v3i5nqZGtEPZAEv5GKq7iMu3QaYrGW+cipsQHvgA=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 

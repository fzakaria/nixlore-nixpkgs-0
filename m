From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli-minimal: 8.3.1.16491 -> 8.4.0.16527
Date: Thu, 12 Nov 2026 14:26:03 +0000
Message-ID: <587214.patch.4533ee9ea87f@nixpkgs.nixlore.dev>
In-Reply-To: <587214@nixpkgs.nixlore.dev>
References: <587214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587214/commits/4533ee9ea87f90c7d99811d733014bb9a5ecf6ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index 1c8eb0f80cb1..c768ddfb493a 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -11,16 +11,16 @@
 
 maven.buildMavenPackage rec {
   pname = "sonar-scanner-cli";
-  version = "8.3.1.16491";
+  version = "8.4.0.16527";
 
   src = fetchFromGitHub {
     owner = "SonarSource";
     repo = "sonar-scanner-cli";
     tag = version;
-    hash = "sha256-W0SrJJDljDEWxSInTgpeARLjyTQgFyLk4mMbjlSe+88=";
+    hash = "sha256-jdBI4SrKHvi/d+xB/4CgnorrXYzRSkgiBqEP+s6sHro=";
   };
 
-  mvnHash = "sha256-07eMgS63BiDv9lqFTnapweWz/t+UaiL61RHU2vEviRk=";
+  mvnHash = "sha256-gfG4fH5TnsxviLlbqCX2m0LycPU+VxchkswxAOT215s=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 

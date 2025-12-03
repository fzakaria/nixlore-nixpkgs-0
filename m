From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli-minimal: 7.3.0.5189 -> 8.0.0.6341
Date: Wed, 03 Dec 2025 19:00:59 +0000
Message-ID: <467557.patch.31f5e901a6f6@nixpkgs.nixlore.dev>
In-Reply-To: <467557@nixpkgs.nixlore.dev>
References: <467557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467557/commits/31f5e901a6f6d2b3f82188c54a658c6951d170bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonar-scanner-cli/package.nix b/pkgs/by-name/so/sonar-scanner-cli/package.nix
index 1f400aa4e543..a9d077ed7830 100644
--- a/pkgs/by-name/so/sonar-scanner-cli/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli/package.nix
@@ -11,16 +11,16 @@
 
 maven.buildMavenPackage rec {
   pname = "sonar-scanner-cli";
-  version = "7.3.0.5189";
+  version = "8.0.0.6341";
 
   src = fetchFromGitHub {
     owner = "SonarSource";
     repo = "sonar-scanner-cli";
     tag = version;
-    hash = "sha256-Vbd+vQKFQo/wzGF4ekcCiEczlyuTD41Liz+nePR9lVA=";
+    hash = "sha256-WYpFB+5icM4YeV9yv5QInMqpF79IEql9xQyKAjBahl8=";
   };
 
-  mvnHash = "sha256-1SPpGu6uQ1Xa0U/DUjfZAXi6SQN/8LImU6THv4e9CSo=";
+  mvnHash = "sha256-fyFInBFqW278ZR0If5kutRLvFGQxlG+ijbKCTUuZeJk=";
 
   mvnParameters = "-Dproject.build.outputTimestamp=1980-01-01T00:00:02Z";
 

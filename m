From: "Adrian Grucza" <adrian.grucza@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli-minimal: add required modules
Date: Tue, 09 Jun 2026 06:57:00 +0000
Message-ID: <529785.patch.908c0cff7eb0@nixpkgs.nixlore.dev>
In-Reply-To: <529785@nixpkgs.nixlore.dev>
References: <529785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529785/commits/908c0cff7eb0bfb9e5d68a3f69bfc48b84611217
X-GitHub-Login: apgrucza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
index 5b31c0da9048..3066332879b9 100644
--- a/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
+++ b/pkgs/by-name/so/sonar-scanner-cli-minimal/package.nix
@@ -10,8 +10,11 @@ sonar-scanner-cli.override {
     jdk = jdk_headless;
     modules = [
       "java.base"
+      "java.desktop"
       "java.logging"
+      "java.management"
       "java.naming"
+      "java.net.http"
       "java.sql"
       "java.xml"
       "jdk.crypto.ec"

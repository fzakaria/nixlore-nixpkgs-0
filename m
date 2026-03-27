From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginxMainline: 1.29.5 -> 1.29.6
Date: Fri, 27 Mar 2026 17:34:33 +0000
Message-ID: <504168.patch.0a2c623cf11b@nixpkgs.nixlore.dev>
In-Reply-To: <504168@nixpkgs.nixlore.dev>
References: <504168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504168/commits/0a2c623cf11b4d9a0e071b7e0f63cca1d0b6ecba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nginx/nginx/releases/tag/release-1.29.7
https://nginx.org/en/CHANGES

fixes:
  - CVE-2026-27654
  - CVE-2026-27784
  - CVE-2026-32647
  - CVE-2026-27651
  - CVE-2026-28753
  - CVE-2026-28755
(cherry picked from commit 20ab162e17394d53cdd560ff5456db1225c2285e)
---
 pkgs/servers/http/nginx/mainline.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/mainline.nix b/pkgs/servers/http/nginx/mainline.nix
index ba6dc4b9408e..5d33385c2bf1 100644
--- a/pkgs/servers/http/nginx/mainline.nix
+++ b/pkgs/servers/http/nginx/mainline.nix
@@ -1,6 +1,6 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.29.5";
-  hash = "sha256-Z0R2ikEUiA83sToEQyROcxvLMTDAoGXX432P1Ymt43Q=";
+  version = "1.29.7";
+  hash = "sha256-Zz+PuMCWHET72UENYWGDFFNgm0QGPT8pSCU/wrVpITk=";
 }

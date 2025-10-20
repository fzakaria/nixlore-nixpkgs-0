From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: 2.14.5 -> 2.14.7
Date: Mon, 20 Oct 2025 15:54:14 +0000
Message-ID: <453896.patch.e6ccf6f5ac80@nixpkgs.nixlore.dev>
In-Reply-To: <453896@nixpkgs.nixlore.dev>
References: <453896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453896/commits/e6ccf6f5ac8028c85bb51bab7b5613b6f7985353
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-61907, CVE-2025-61908, CVE-2025-61909 and CVE-2025-48057.

https://github.com/Icinga/icinga2/releases/tag/v2.14.7
https://github.com/Icinga/icinga2/releases/tag/v2.14.6

Not-cherry-picked-because: unstable is on 2.15
---
 pkgs/servers/monitoring/icinga2/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
index 1e27f97ac520..2c1f9286af14 100644
--- a/pkgs/servers/monitoring/icinga2/default.nix
+++ b/pkgs/servers/monitoring/icinga2/default.nix
@@ -30,13 +30,13 @@
 
 stdenv.mkDerivation rec {
   pname = "icinga2${nameSuffix}";
-  version = "2.14.5";
+  version = "2.14.7";
 
   src = fetchFromGitHub {
     owner = "icinga";
     repo = "icinga2";
-    rev = "v${version}";
-    hash = "sha256-5FQIcOvuq1GHX80rYuZ3jCM3CF9Fq1149nvlO1njqfA=";
+    tag = "v${version}";
+    hash = "sha256-tgWgBitBUz5Yv35DNtC/gjr9QB1K9PDzys6w+flKKtc=";
   };
 
   patches = [

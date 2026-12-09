From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxStable: 1.30.8 -> 1.30.9
Date: Wed, 09 Dec 2026 22:48:58 +0000
Message-ID: <600070.patch.c367806bd94d@nixpkgs.nixlore.dev>
In-Reply-To: <600070@nixpkgs.nixlore.dev>
References: <600070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600070/commits/c367806bd94dc55944bb90359aa592f459b2b741
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
  - CVE-2026-137663
  - CVE-2026-141128
  - CVE-2026-141132
  - CVE-2026-141133
  - CVE-2026-141135
  - CVE-2026-141138

https://nginx.org/en/CHANGES-1.30

(cherry picked from commit 547981cd8dfe56f0ec62ccce0c326a008007e36a)
---
 pkgs/servers/http/nginx/stable.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/nginx/stable.nix b/pkgs/servers/http/nginx/stable.nix
index 621c4916d740..deca2b162a03 100644
--- a/pkgs/servers/http/nginx/stable.nix
+++ b/pkgs/servers/http/nginx/stable.nix
@@ -1,7 +1,7 @@
 { callPackage, ... }@args:
 
 callPackage ./generic.nix args {
-  version = "1.30.8";
-  hash = "sha256-+GcxStoy5xe5SZMIWWVsSKctxmV67FmNtYry+YpA4cE=";
+  version = "1.30.9";
+  hash = "sha256-rJ0r3ubaH5jhLu3yV3UEjassoiU6SXn1TwQC6q9BQDk=";
   flavor = "stable";
 }

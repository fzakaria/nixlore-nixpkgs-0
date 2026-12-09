From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginxStable: 1.30.8 -> 1.30.9
Date: Wed, 09 Dec 2026 16:32:30 +0000
Message-ID: <599910.patch.547981cd8dfe@nixpkgs.nixlore.dev>
In-Reply-To: <599910@nixpkgs.nixlore.dev>
References: <599910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599910/commits/547981cd8dfe56f0ec62ccce0c326a008007e36a
X-GitHub-Login: leona-ya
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

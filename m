From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] coqPackages.async-test: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:01:53 +0000
Message-ID: <444273.patch.731a7b0994a1@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/731a7b0994a1dfc16737167d47605a921abd9346
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/async-test/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/async-test/default.nix b/pkgs/development/coq-modules/async-test/default.nix
index 9e5333116bff..c18d2558f479 100644
--- a/pkgs/development/coq-modules/async-test/default.nix
+++ b/pkgs/development/coq-modules/async-test/default.nix
@@ -25,7 +25,7 @@ mkCoqDerivation {
       }
     ] null;
   release = {
-    "0.1.0".sha256 = "sha256-0DBUS20337tpBi64mlJIWTQvIAdUvWbFCM9Sat7MEA8=";
+    "0.1.0".hash = "sha256-0DBUS20337tpBi64mlJIWTQvIAdUvWbFCM9Sat7MEA8=";
   };
   releaseRev = v: "v${v}";
 

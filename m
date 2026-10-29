From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timoni: 0.35.0 -> 0.36.0
Date: Thu, 29 Oct 2026 05:07:13 +0000
Message-ID: <580385.patch.0a324cf1235b@nixpkgs.nixlore.dev>
In-Reply-To: <580385@nixpkgs.nixlore.dev>
References: <580385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580385/commits/0a324cf1235bab62edb594e4ab04185516fef507
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timoni/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/timoni/package.nix b/pkgs/by-name/ti/timoni/package.nix
index e0acf1ec8274..e6fb1c697f3c 100644
--- a/pkgs/by-name/ti/timoni/package.nix
+++ b/pkgs/by-name/ti/timoni/package.nix
@@ -11,16 +11,16 @@
 # Requires Go 1.27; switch back to buildGoModule once the default is updated.
 buildGo127Module (finalAttrs: {
   pname = "timoni";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     owner = "stefanprodan";
     repo = "timoni";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZS8ebKFxqEWuZD98tqyWOC/AocSXhHctFZ7kSAfPHdQ=";
+    hash = "sha256-Id0qPABQ94kCy6cVSkQC3AjqOJgFH2xVpYnT107dL+o=";
   };
 
-  vendorHash = "sha256-PmN6zdxNJFleB3CVjOxI/AMglVEmzqtr4dYSLG3HKWY=";
+  vendorHash = "sha256-NJLFVjG8+FAxBEyuqjTWeUG7jyB1UN7zirl48q1xoDw=";
 
   subPackages = [ "cmd/timoni" ];
   nativeBuildInputs = [ installShellFiles ];

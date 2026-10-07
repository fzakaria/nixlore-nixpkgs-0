From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-task: 3.53.1 -> 3.55.0
Date: Wed, 07 Oct 2026 00:43:17 +0000
Message-ID: <571117.patch.4f7c133c9d2e@nixpkgs.nixlore.dev>
In-Reply-To: <571117@nixpkgs.nixlore.dev>
References: <571117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571117/commits/4f7c133c9d2edffeaec1944993d64365baa5329a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-task/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index e52f5b2f2a5c..34e1135e80ea 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-task";
-  version = "3.53.1";
+  version = "3.55.0";
 
   src = fetchFromGitHub {
     owner = "go-task";
     repo = "task";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YVAWNXCcXubMMp0/08q+IRomBvYm0Q6E0qlazjxXe2g=";
+    hash = "sha256-iGijxHTMFxN/rv30aZwYNq7N4ThX9VZpYmmFHGl71AI=";
   };
 
-  vendorHash = "sha256-R8PmZ40Y+HPM07iBYTLn48d+5Tw6aj7raL49Ow2iCB8=";
+  vendorHash = "sha256-UN9v0gl5M3gP/j6Af1nuojT7pq+DlUu0aY0B9tXEGUA=";
 
   nativeBuildInputs = [ installShellFiles ];
 

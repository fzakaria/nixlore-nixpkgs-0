From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-policy-agent: 1.16.2 -> 1.19.0
Date: Thu, 28 May 2026 20:48:49 +0000
Message-ID: <525348.patch.78d94bcdccd5@nixpkgs.nixlore.dev>
In-Reply-To: <525348@nixpkgs.nixlore.dev>
References: <525348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525348/commits/78d94bcdccd56a79744e0ec83947bdd703bf0f78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-policy-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 2c01ed3a1b14..d4ffebff0c0c 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -14,7 +14,7 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "open-policy-agent";
-  version = "1.16.2";
+  version = "1.19.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,10 +23,10 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "opa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f9t/BB0ldSUTaApjM75W9nw7jRC8Hp1t/KFRM/ky67s=";
+    hash = "sha256-AHDCiJOXvJe+2sd1mK6quUDIGuRSecY8CwiA078DNrE=";
   };
 
-  vendorHash = "sha256-m+Mb2Llny7O9cfn8Js7MEaeYM9zC/CwWBAuliWE7G1E=";
+  vendorHash = "sha256-ElqyT5dllacm49PEdxAVvEO7aV5W0ga1N0tb3qIy/cA=";
 
   nativeBuildInputs = [ installShellFiles ];
 

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes-metrics-server: 0.6.4 -> 0.9.1
Date: Mon, 13 Jul 2026 14:28:01 +0000
Message-ID: <541472.patch.94f91c6050fa@nixpkgs.nixlore.dev>
In-Reply-To: <541472@nixpkgs.nixlore.dev>
References: <541472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541472/commits/94f91c6050faf5fc84efc2dfcb5d2e5240846651
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubernetes-metrics-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubernetes-metrics-server/package.nix b/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
index 6aa52a6dda94..511b6703b957 100644
--- a/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
+++ b/pkgs/by-name/ku/kubernetes-metrics-server/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubernetes-metrics-server";
-  version = "0.6.4";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "kubernetes-sigs";
     repo = "metrics-server";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-e9iFOe2iZaKbYNUk0vuyzcGDCNxot34kRH06L5UQs4I=";
+    sha256 = "sha256-1yzX1GkuCA321Z+v4XQqzO6Leuy5DhUUU0l8wlYJ16Y=";
   };
 
-  vendorHash = "sha256-BR9mBBH5QE3FMTNtyHfHA1ei18CIDr5Yhvg28hGbDR4=";
+  vendorHash = "sha256-r1E2ZxLLVcZEZd8iih3SJhkjfUeN48NWuZbxgwxCpYE=";
 
   preCheck = ''
     # the e2e test breaks the sandbox, so let's skip that

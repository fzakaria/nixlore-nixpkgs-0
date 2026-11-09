From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rabbitmq: 2.22.5 -> 2.23.2
Date: Mon, 09 Nov 2026 17:33:56 +0000
Message-ID: <585598.patch.44af14fccc26@nixpkgs.nixlore.dev>
In-Reply-To: <585598@nixpkgs.nixlore.dev>
References: <585598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585598/commits/44af14fccc26591f8e0a0cc714b4f99308bb5364
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rabbitmq/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
index a4b67f177857..b5600eb8ee1f 100644
--- a/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
+++ b/pkgs/by-name/ku/kubectl-rabbitmq/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-rabbitmq";
-  version = "2.22.5";
+  version = "2.23.2";
 
   src = fetchFromGitHub {
     owner = "rabbitmq";
     repo = "cluster-operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BnxOUFXlHz8+uXa7OPWFxNs45lN0QTelN0CIvGudekk=";
+    hash = "sha256-f3Y2SWvKG6AKILG7IJfpDfzW2ZEWme/mhjUdcg5pCak=";
   };
 
   modRoot = "kubectl-rabbitmq";
 
-  vendorHash = "sha256-DcD++p/ivqnkC4I/S4wSpjPmUhTOjjN+jk3glvIEi+0=";
+  vendorHash = "sha256-uXMv37rVP0NZZx1fVCtmupd0FG3Ojshh2fAQ9T+VWmU=";
 
   ldflags = [
     "-s"

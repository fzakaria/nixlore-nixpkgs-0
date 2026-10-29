From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitea-mcp-server: 1.9.0 -> 1.13.0
Date: Thu, 29 Oct 2026 21:21:22 +0000
Message-ID: <580684.patch.de6a97728206@nixpkgs.nixlore.dev>
In-Reply-To: <580684@nixpkgs.nixlore.dev>
References: <580684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580684/commits/de6a977282063dd36d915e94ba9f88602ce54d92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-mcp-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-mcp-server/package.nix b/pkgs/by-name/gi/gitea-mcp-server/package.nix
index f846eb1c94a5..4c8b0ab5ca06 100644
--- a/pkgs/by-name/gi/gitea-mcp-server/package.nix
+++ b/pkgs/by-name/gi/gitea-mcp-server/package.nix
@@ -6,17 +6,17 @@
 
 buildGo127Module (finalAttrs: {
   pname = "gitea-mcp-server";
-  version = "1.9.0";
+  version = "1.13.0";
 
   src = fetchFromGitea {
     domain = "gitea.com";
     owner = "gitea";
     repo = "gitea-mcp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FB5T8Ddp1wBBc2PwrSSMbZcE8GP9ZUlK4ScvJf9ELcw=";
+    hash = "sha256-379IggMIyKSmyFRzrrILj2wk8ZPYn5w3jxFkyIPfmIA=";
   };
 
-  vendorHash = "sha256-q4qQnxPJ50cLt6liQ39a97hYCaK39StrKzHxsBSO0xU=";
+  vendorHash = "sha256-IRzkeTlbLvnyVpAB1Qte4mE6/3hRKj5nkZRQN1JJGeI=";
 
   subPackages = [ "." ];
 

From: "leigh capili" <leigh@null.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd-operator-mcp: add stealthybox as maintainer
Date: Thu, 30 Apr 2026 13:47:06 +0000
Message-ID: <515072.patch.b3cfc059c9b7@nixpkgs.nixlore.dev>
In-Reply-To: <515072@nixpkgs.nixlore.dev>
References: <515072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515072/commits/b3cfc059c9b70e2d318729700e72b6ced79e7490
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50ecb26ca1985ee32fda5cef334063a7eec1bf52)
---
 pkgs/by-name/fl/fluxcd-operator-mcp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
index d6383e9ef221..f3447c9607f9 100644
--- a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
@@ -62,6 +62,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
       mattfield
+      stealthybox
     ];
     mainProgram = "flux-operator-mcp";
   };

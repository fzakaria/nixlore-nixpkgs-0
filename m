From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] argocd: enable structuredAttrs
Date: Mon, 30 Nov 2026 11:38:24 +0000
Message-ID: <595521.patch.234da5954f2e@nixpkgs.nixlore.dev>
In-Reply-To: <595521@nixpkgs.nixlore.dev>
References: <595521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595521/commits/234da5954f2ea9d729cafda908afd5ba0cecad29
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argocd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/argocd/package.nix b/pkgs/by-name/ar/argocd/package.nix
index 298641db23ce..66a9322cdf63 100644
--- a/pkgs/by-name/ar/argocd/package.nix
+++ b/pkgs/by-name/ar/argocd/package.nix
@@ -110,6 +110,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Declarative continuous deployment for Kubernetes";
     mainProgram = "argocd";

From: "thatmlopsguy" <165834479+thatmlopsguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] package.nix: add __structuredAttrs for improved attribute handling
Date: Sat, 24 Oct 2026 10:29:07 +0000
Message-ID: <578269.patch.f7658800a765@nixpkgs.nixlore.dev>
In-Reply-To: <578269@nixpkgs.nixlore.dev>
References: <578269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578269/commits/f7658800a7659aa1dc6f62c8a407e8faae6b7d35
X-GitHub-Login: thatmlopsguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octodoctor-argocd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/octodoctor-argocd/package.nix b/pkgs/by-name/oc/octodoctor-argocd/package.nix
index 119a56bb6f0c..cd9ae6eff452 100644
--- a/pkgs/by-name/oc/octodoctor-argocd/package.nix
+++ b/pkgs/by-name/oc/octodoctor-argocd/package.nix
@@ -19,6 +19,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-pEwDSRnokQMI4Ckg8tvqzvkae+AyHEfk7CkdS8YS31c=";
 
+  __structuredAttrs = true;
+
   env.CGO_ENABLED = 0;
 
   ldflags = [

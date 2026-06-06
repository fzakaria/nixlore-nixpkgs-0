From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] clipse: add meta.changelog
Date: Sat, 06 Jun 2026 00:51:53 +0000
Message-ID: <528630.patch.67e808253f3e@nixpkgs.nixlore.dev>
In-Reply-To: <528630@nixpkgs.nixlore.dev>
References: <528630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528630/commits/67e808253f3ed6a8fd3181e3a44a4ad51188f116
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
index 004bb1840fc4..6268cbb742c5 100644
--- a/pkgs/by-name/cl/clipse/package.nix
+++ b/pkgs/by-name/cl/clipse/package.nix
@@ -69,6 +69,7 @@ buildGoModule (finalAttrs: {
   proxyVendor = true;
 
   meta = {
+    changelog = "https://github.com/savedra1/clipse/blob/main/CHANGELOG.md";
     description = "Useful clipboard manager TUI for Unix";
     homepage = "https://github.com/savedra1/clipse";
     license = lib.licenses.mit;

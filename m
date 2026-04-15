From: "JackDanna" <jackdanna78@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fable: enable on Darwin
Date: Wed, 15 Apr 2026 21:29:18 +0000
Message-ID: <510424.patch.19ec02c44ef4@nixpkgs.nixlore.dev>
In-Reply-To: <510424@nixpkgs.nixlore.dev>
References: <510424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510424/commits/19ec02c44ef4afeda985d48bc61a3ada7ccf9db3
X-GitHub-Login: JackDanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fable/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fable/package.nix b/pkgs/by-name/fa/fable/package.nix
index 3660d752767b..455440fcb633 100644
--- a/pkgs/by-name/fa/fable/package.nix
+++ b/pkgs/by-name/fa/fable/package.nix
@@ -23,7 +23,7 @@ buildDotnetGlobalTool (finalAttrs: {
     homepage = "https://github.com/fable-compiler/fable";
     changelog = "https://github.com/fable-compiler/fable/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       anpin
       mdarocha

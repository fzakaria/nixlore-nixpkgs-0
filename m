From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/58] xssproxy: correct license to MIT
Date: Sat, 26 Sep 2026 23:28:49 +0000
Message-ID: <567277.patch.51cee3059735@nixpkgs.nixlore.dev>
In-Reply-To: <567277@nixpkgs.nixlore.dev>
References: <567277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567277/commits/51cee30597353dd7195a374f0176ccb67ff5aa67
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xssproxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xs/xssproxy/package.nix b/pkgs/by-name/xs/xssproxy/package.nix
index 362586c1dc5c..92c3e201864e 100644
--- a/pkgs/by-name/xs/xssproxy/package.nix
+++ b/pkgs/by-name/xs/xssproxy/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Forward freedesktop.org Idle Inhibition Service calls to Xss";
     mainProgram = "xssproxy";
     homepage = "https://github.com/vincentbernat/xssproxy";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ benley ];
     platforms = lib.platforms.unix;
   };

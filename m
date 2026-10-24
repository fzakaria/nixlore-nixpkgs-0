From: "jan" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zen-browser-unwrapped: remove vertical tabs from description
Date: Sat, 24 Oct 2026 15:55:26 +0000
Message-ID: <578360.patch.01cb3a71ec81@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360/commits/01cb3a71ec81e2af25b0b95c739737c8b4449e5d
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen-browser-unwrapped/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
index ae6cc5f60468..e1103b01b7c2 100644
--- a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
@@ -176,7 +176,7 @@ in
     };
 
     meta = {
-      description = "Firefox-based browser with vertical tabs and workspaces";
+      description = "Firefox-based browser with workspaces";
       homepage = "https://zen-browser.app/";
       changelog = "https://github.com/zen-browser/desktop/releases/tag/${version}";
       license = lib.licenses.mpl20;

From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix wm class
Date: Mon, 28 Sep 2026 11:15:48 +0000
Message-ID: <567834.patch.a8e048cfe8cc@nixpkgs.nixlore.dev>
In-Reply-To: <567834@nixpkgs.nixlore.dev>
References: <567834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567834/commits/a8e048cfe8cc3d3d44de75bdb39eb786235dd04a
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/linux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index 60aa62fd9aa5..82e96e534d25 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -93,7 +93,7 @@ flutter341.buildFlutterApplication (finalAttrs: {
       exec = "localsend_app %U";
       icon = "localsend";
       desktopName = "LocalSend";
-      startupWMClass = "localsend_app";
+      startupWMClass = "org.localsend.localsend_app";
       comment = meta.description;
       genericName = "File Transfer";
       categories = [

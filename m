From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lgogdownloader: update meta, add `keenanweaver` to maintainers
Date: Mon, 14 Sep 2026 02:19:01 +0000
Message-ID: <563063.patch.566366033dc9@nixpkgs.nixlore.dev>
In-Reply-To: <563063@nixpkgs.nixlore.dev>
References: <563063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563063/commits/566366033dc9ace46a6a45937f89853f198ae217
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgogdownloader/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/lg/lgogdownloader/package.nix b/pkgs/by-name/lg/lgogdownloader/package.nix
index cb90033d82e4..02493f0258f0 100644
--- a/pkgs/by-name/lg/lgogdownloader/package.nix
+++ b/pkgs/by-name/lg/lgogdownloader/package.nix
@@ -56,6 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    description = "Unofficial GOG.com downloader";
+    homepage = "https://sites.google.com/site/gogdownloader/";
+    changelog = "https://github.com/Sude-/lgogdownloader/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [
+      _0x4A6F
+      keenanweaver
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "lgogdownloader";
   };

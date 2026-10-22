From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fcitx5-qt: `__structuredAttrs`
Date: Thu, 22 Oct 2026 17:51:01 +0000
Message-ID: <577473.patch.a093b17cfc03@nixpkgs.nixlore.dev>
In-Reply-To: <577473@nixpkgs.nixlore.dev>
References: <577473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577473/commits/a093b17cfc039311062cf67771e8473cf6ea3cab
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not change the output (modulo path)
---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index cf6653ea087b..403d54bed4c4 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace \$"{CMAKE_INSTALL_QT${majorVersion}PLUGINDIR}" $out/${qtbase.qtPluginPrefix}
   '';
 
+  __structuredAttrs = true;
   cmakeFlags = [
     "-DENABLE_QT4=OFF"
     "-DENABLE_QT5=OFF"

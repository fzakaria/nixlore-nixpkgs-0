From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fcitx5-qt: split `dev` output
Date: Thu, 22 Oct 2026 17:51:03 +0000
Message-ID: <577473.patch.f8016829f059@nixpkgs.nixlore.dev>
In-Reply-To: <577473@nixpkgs.nixlore.dev>
References: <577473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577473/commits/f8016829f059936cf90796bf9d0aafe82f611792
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
index 978661b584ed..3c831df2e2ba 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   cmakeFlags = [
     "-DENABLE_QT4=OFF"
     "-DENABLE_QT5=OFF"

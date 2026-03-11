From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] onnxruntime: add caniko as maintainer
Date: Wed, 11 Mar 2026 19:35:10 +0000
Message-ID: <499005.patch.0d0b790a3dc0@nixpkgs.nixlore.dev>
In-Reply-To: <499005@nixpkgs.nixlore.dev>
References: <499005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499005/commits/0d0b790a3dc04f4af226dca77fd3c8578293f91a
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 67feff7a4b62..291aca1e0bc5 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -403,6 +403,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      caniko
       puffnfresh
       ck3d
     ];

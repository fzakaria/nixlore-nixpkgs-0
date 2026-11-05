From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] openrct2: use src.tag in changelog
Date: Thu, 05 Nov 2026 19:45:20 +0000
Message-ID: <583759.patch.821c8d202c93@nixpkgs.nixlore.dev>
In-Reply-To: <583759@nixpkgs.nixlore.dev>
References: <583759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583759/commits/821c8d202c933b4f25c491f0685f6226ef7a1c50
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index d11a80e382e7..76999ca8af92 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -233,7 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
       the game settings and specify the path to the data directory.
     '';
     homepage = "https://openrct2.io";
-    changelog = "https://github.com/OpenRCT2/OpenRCT2/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/OpenRCT2/OpenRCT2/releases/tag/${finalAttrs.src.tag}";
     downloadPage = "https://github.com/OpenRCT2/OpenRCT2/releases";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [

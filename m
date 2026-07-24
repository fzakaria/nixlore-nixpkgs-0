From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] obs-studio: meta: add changelog
Date: Fri, 24 Jul 2026 21:29:48 +0000
Message-ID: <545398.patch.e824f8c7a940@nixpkgs.nixlore.dev>
In-Reply-To: <545398@nixpkgs.nixlore.dev>
References: <545398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545398/commits/e824f8c7a940649b89d71475ce390be7066a69fa
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index a9318a0611cd..ecb10ba4ca64 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -253,6 +253,7 @@ stdenv.mkDerivation (finalAttrs: {
       video content, efficiently
     '';
     homepage = "https://obsproject.com";
+    changelog = "https://github.com/obsproject/obs-studio/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       jb55
       materus

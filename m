From: "zaldnoay" <zaldnoay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bililiverecorder: Fix changelog URL
Date: Mon, 04 May 2026 17:11:03 +0000
Message-ID: <516578.patch.563d020fd451@nixpkgs.nixlore.dev>
In-Reply-To: <516578@nixpkgs.nixlore.dev>
References: <516578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516578/commits/563d020fd4510b180bc046683adb5aae76187c8d
X-GitHub-Login: zaldnoay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bililiverecorder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bililiverecorder/package.nix b/pkgs/by-name/bi/bililiverecorder/package.nix
index 6c1831380660..2267033f964c 100644
--- a/pkgs/by-name/bi/bililiverecorder/package.nix
+++ b/pkgs/by-name/bi/bililiverecorder/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Convenient free open source bilibili live recording tool";
     homepage = "https://rec.danmuji.org/";
-    changelog = "https://github.com/BililiveRecorder/BililiveRecorder/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/BililiveRecorder/BililiveRecorder/releases/tag/v${finalAttrs.version}";
     mainProgram = "BililiveRecorder";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ zaldnoay ];

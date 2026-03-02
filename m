From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] TODO: squash this into previous commits
Date: Mon, 02 Mar 2026 23:39:58 +0000
Message-ID: <496013.patch.395c5d024bce@nixpkgs.nixlore.dev>
In-Reply-To: <496013@nixpkgs.nixlore.dev>
References: <496013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496013/commits/395c5d024bce794fcaac82bf320a9a3d2e083316
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `meta.mainProgram` to satisfy `lib.getExec`
---
 pkgs/by-name/de/deep-live-cam/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deep-live-cam/package.nix b/pkgs/by-name/de/deep-live-cam/package.nix
index 95c5b4cfb5e2..8ba12f42901a 100644
--- a/pkgs/by-name/de/deep-live-cam/package.nix
+++ b/pkgs/by-name/de/deep-live-cam/package.nix
@@ -194,6 +194,7 @@ python312Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/hacksider/Deep-Live-Cam/tree/${finalAttrs.version}";
     ## TODO: maybe double-check license is restricted to only AGPL v3
     license = with lib.licenses; [ agpl3Only ];
+    mainProgram = finalAttrs.pname;
     maintainers = with lib.maintainers; [
       S0AndS0
     ];

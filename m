From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] openshot-qt: reference upstream fix submissions
Date: Mon, 05 Oct 2026 11:51:52 +0000
Message-ID: <570485.patch.41287a5a6d7a@nixpkgs.nixlore.dev>
In-Reply-To: <570485@nixpkgs.nixlore.dev>
References: <570485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570485/commits/41287a5a6d7a22c5a828873d2c444827ebc4b5b0
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link the saved export settings and Wayland desktop identity patches to their OpenShot draft pull requests.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/op/openshot-qt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openshot-qt/package.nix b/pkgs/by-name/op/openshot-qt/package.nix
index 82cef8eba034..c821aa71af01 100644
--- a/pkgs/by-name/op/openshot-qt/package.nix
+++ b/pkgs/by-name/op/openshot-qt/package.nix
@@ -21,7 +21,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   format = "setuptools";
 
   patches = [
+    # https://github.com/OpenShot/openshot-qt/pull/6176
     ./recover-invalid-export-settings.patch
+    # https://github.com/OpenShot/openshot-qt/pull/6175
     ./fix-wayland-app-id.patch
   ];
 

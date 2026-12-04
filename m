From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sord: enable structuredAttrs
Date: Fri, 04 Dec 2026 14:36:41 +0000
Message-ID: <597523.patch.e473bfea46b1@nixpkgs.nixlore.dev>
In-Reply-To: <597523@nixpkgs.nixlore.dev>
References: <597523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597523/commits/e473bfea46b1c7b99adb33d66b8b9ebca87001db
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sord/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/so/sord/package.nix b/pkgs/by-name/so/sord/package.nix
index 26ac8d066c10..1f8a24440707 100644
--- a/pkgs/by-name/so/sord/package.nix
+++ b/pkgs/by-name/so/sord/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  __structuredAttrs = true;
+
   doCheck = true;
 
   meta = {

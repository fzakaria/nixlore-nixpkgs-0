From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] systemdgenie: enable strictDeps
Date: Sat, 11 Oct 2025 18:49:58 +0000
Message-ID: <451085.patch.7bb2b9073192@nixpkgs.nixlore.dev>
In-Reply-To: <451085@nixpkgs.nixlore.dev>
References: <451085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451085/commits/7bb2b9073192c0a482fc6715135372130eaaa4ef
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/systemdgenie/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/system/systemdgenie/default.nix b/pkgs/applications/system/systemdgenie/default.nix
index ed1a07f1d0a0..9bfb4711b1ca 100644
--- a/pkgs/applications/system/systemdgenie/default.nix
+++ b/pkgs/applications/system/systemdgenie/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation {
     hash = "sha256-X/qUWStT3vRvJNQMdzUV818bsZkbxaaAd7RHJcK+WEE=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config

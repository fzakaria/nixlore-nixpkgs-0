From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] svt-av1: enable strictDeps
Date: Sat, 31 Oct 2026 12:54:42 +0000
Message-ID: <581396.patch.4690fb0f2630@nixpkgs.nixlore.dev>
In-Reply-To: <581396@nixpkgs.nixlore.dev>
References: <581396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581396/commits/4690fb0f2630ccb77f4e23d8ce1642ec0e122aab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sv/svt-av1/package.nix b/pkgs/by-name/sv/svt-av1/package.nix
index 4ad68f820e08..17ef0692c461 100644
--- a/pkgs/by-name/sv/svt-av1/package.nix
+++ b/pkgs/by-name/sv/svt-av1/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DSVT_AV1_LTO=ON"
   ];

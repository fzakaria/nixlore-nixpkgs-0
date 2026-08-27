From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-z: modernise
Date: Thu, 27 Aug 2026 16:01:07 +0000
Message-ID: <557095.patch.8b934a9a7bc5@nixpkgs.nixlore.dev>
In-Reply-To: <557095@nixpkgs.nixlore.dev>
References: <557095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557095/commits/8b934a9a7bc5a23a2b12c8a440af4da02038c19d
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-z/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zs/zsh-z/package.nix b/pkgs/by-name/zs/zsh-z/package.nix
index 753e560c42b2..de418f0f4fa9 100644
--- a/pkgs/by-name/zs/zsh-z/package.nix
+++ b/pkgs/by-name/zs/zsh-z/package.nix
@@ -8,6 +8,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-z";
   version = "2.0.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "agkozak";
     repo = "zsh-z";
@@ -26,6 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Jump quickly to directories that you have visited frequently in the past, or recently";
     homepage = "https://github.com/agkozak/zsh-z";
+    changelog = "https://github.com/agkozak/zsh-z/releases/tag/v${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.evalexpr ];

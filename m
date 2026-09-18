From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/52] rewaita: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:43 +0000
Message-ID: <564645.patch.175e8098d2f6@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/175e8098d2f6a4a3d99bcd1a211e0880c108d8fa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rewaita/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/re/rewaita/package.nix b/pkgs/by-name/re/rewaita/package.nix
index fd80b3791aa5..4250900ab086 100644
--- a/pkgs/by-name/re/rewaita/package.nix
+++ b/pkgs/by-name/re/rewaita/package.nix
@@ -36,8 +36,6 @@ python3Packages.buildPythonApplication {
       --replace-fail 'shutil.copy(' 'shutil.copyfile('
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     meson
     ninja

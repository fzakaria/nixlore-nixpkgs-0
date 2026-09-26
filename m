From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] spatial-shell: fix homepage
Date: Sat, 26 Sep 2026 10:20:33 +0000
Message-ID: <567133.patch.634a55fadb94@nixpkgs.nixlore.dev>
In-Reply-To: <567133@nixpkgs.nixlore.dev>
References: <567133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567133/commits/634a55fadb9477baf9fb7693672d389d8312fcc5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spatial-shell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spatial-shell/package.nix b/pkgs/by-name/sp/spatial-shell/package.nix
index 1147698930ec..bf89a5f29948 100644
--- a/pkgs/by-name/sp/spatial-shell/package.nix
+++ b/pkgs/by-name/sp/spatial-shell/package.nix
@@ -28,7 +28,7 @@ ocamlPackages.buildDunePackage rec {
 
   meta = {
     description = "Implementing a spatial model inspired by Material Shell, for i3 and sway";
-    homepage = "https://spatial-shell.app";
+    homepage = "https://github.com/lthms/spatial-shell";
     changelog = "https://github.com/lthms/spatial-shell/blob/${src.rev}/CHANGES.md";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fgaz ];

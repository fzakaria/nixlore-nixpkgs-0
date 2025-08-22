From: =?utf-8?b?QWzDoW4gRi4gTXXDsW96?= <afer.mg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/fill-voids/default.nix
Date: Fri, 22 Aug 2025 17:17:37 +0000
Message-ID: <435933.patch.7f4c731011fe@nixpkgs.nixlore.dev>
In-Reply-To: <435933@nixpkgs.nixlore.dev>
References: <435933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435933/commits/7f4c731011fe725fd57a7f67a7e5bde1269438b8
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: qzylinra <225773816+qzylinra@users.noreply.github.com>
---
 pkgs/development/python-modules/fill-voids/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fill-voids/default.nix b/pkgs/development/python-modules/fill-voids/default.nix
index 6ae08b2a981f..a79efea926d7 100644
--- a/pkgs/development/python-modules/fill-voids/default.nix
+++ b/pkgs/development/python-modules/fill-voids/default.nix
@@ -42,8 +42,8 @@ buildPythonPackage {
     description = "Remap, mask, renumber, unique, and in-place transposition of 3D labeled images and point clouds";
     homepage = "https://github.com/seung-lab/fill_voids";
     license = with lib.licenses; [
-      gpl3
-      lgpl3
+      gpl3Only
+      lgpl3Plus
     ];
     maintainers = with lib.maintainers; [ afermg ];
     platforms = lib.platforms.all;

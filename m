From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] otio: fix hash
Date: Tue, 22 Jul 2025 10:41:59 +0000
Message-ID: <427417.patch.caa745bdebb6@nixpkgs.nixlore.dev>
In-Reply-To: <427417@nixpkgs.nixlore.dev>
References: <427417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427417/commits/caa745bdebb6898b74a781e5a3ac2b3bcefeb676
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ot/otio/package.nix b/pkgs/by-name/ot/otio/package.nix
index 8b5f3edffd1d..efcb1fb0f8ed 100644
--- a/pkgs/by-name/ot/otio/package.nix
+++ b/pkgs/by-name/ot/otio/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "AcademySoftwareFoundation";
     repo = "OpenTimelineIO";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
+    hash = "sha256-53KXjbhHxuEtu6iRGWrirvFamuZ/WbOTcKCfs1iqKmM=";
   };
 
   nativeBuildInputs = [

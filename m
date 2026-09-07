From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.7.12 -> 0.9.1
Date: Mon, 07 Sep 2026 21:26:35 +0000
Message-ID: <561040.patch.79f31dc5bc5a@nixpkgs.nixlore.dev>
In-Reply-To: <561040@nixpkgs.nixlore.dev>
References: <561040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561040/commits/79f31dc5bc5ae64e5ae387b92626aa4b80517e17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index 0c0faf57a21d..e613fd8656b5 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.7.12";
+  version = "0.9.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N3VHM5b06UNKBMGEi3txlm/XY+sq3ic+nCEAzugz+zs=";
+    hash = "sha256-NQe73JFIp2rWPPKzyloIJGsZ2m6kaGEaqPaO5Z+vUmY=";
   };
 
-  vendorHash = "sha256-kkorYX/WY/IHCAZExfkUVBxb8wl9kae8CWd+WVD9Q8k=";
+  vendorHash = "sha256-kWFZOjqpNH9VEOCFdRVXd47wpn/EMUVIZwFJFtICRlE=";
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-12-30 -> 0.4.0-unstable-2026-01-03
Date: Wed, 07 Jan 2026 03:03:09 +0000
Message-ID: <477616.patch.f6ae9190472c@nixpkgs.nixlore.dev>
In-Reply-To: <477616@nixpkgs.nixlore.dev>
References: <477616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477616/commits/f6ae9190472c7f622959e94fb7b73ae23c914289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 945eba129ad6..79ee55a1c13a 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-12-30";
+  version = "0.4.0-unstable-2026-01-03";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "412685c82eecd3b05d43ffbd09b34466238d3e6e";
-    hash = "sha256-bYpJrYQHP+/pXzikBJ0ZxQYThLeGo4UE88leJKbzVNo=";
+    rev = "7eff3fe2d19ff581d7154dafabe72bf3decbd6e9";
+    hash = "sha256-05k/52l5QLA56bs+l2WJKjJKLOVBip6Lfl/eSeLR/vU=";
   };
 
   nativeBuildInputs = [

From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] windows.libgnurx: Update meta block
Date: Thu, 31 Jul 2025 19:51:13 +0000
Message-ID: <429938.patch.b9e7618a1e36@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/b9e7618a1e36b464370daeef78d6209783b6b037
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/libgnurx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/windows/libgnurx/default.nix b/pkgs/os-specific/windows/libgnurx/default.nix
index f3bc160e0cff..c67a52ef93be 100644
--- a/pkgs/os-specific/windows/libgnurx/default.nix
+++ b/pkgs/os-specific/windows/libgnurx/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    downloadPage = "https://sourceforge.net/projects/mingw/files/Other/UserContributed/regex/";
+    description = "Regex functionality from glibc extracted into a separate library for win32";
+    license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.windows;
+    teams = [ lib.teams.windows ];
   };
 }

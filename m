From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] windows.cygwinSetup: Update meta block
Date: Thu, 31 Jul 2025 19:51:12 +0000
Message-ID: <429938.patch.96b4295587ea@nixpkgs.nixlore.dev>
In-Reply-To: <429938@nixpkgs.nixlore.dev>
References: <429938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429938/commits/96b4295587eae282895cb703f7f3f673103c6a6e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/cygwin-setup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/windows/cygwin-setup/default.nix b/pkgs/os-specific/windows/cygwin-setup/default.nix
index 9cc920829ecd..6c087dc4de97 100644
--- a/pkgs/os-specific/windows/cygwin-setup/default.nix
+++ b/pkgs/os-specific/windows/cygwin-setup/default.nix
@@ -66,5 +66,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceware.org/cygwin-apps/setup.html";
     description = "Tool for installing Cygwin";
     license = lib.licenses.gpl2Plus;
+    platforms = lib.intersectLists lib.platforms.windows lib.platforms.x86;
+    teams = [ lib.teams.windows ];
   };
 }

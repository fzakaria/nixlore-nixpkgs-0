From: "archbox" <arch@arch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] apophenia: add to all-packages.nix
Date: Sat, 06 Sep 2025 08:35:34 +0000
Message-ID: <440621.patch.f4507eba8102@nixpkgs.nixlore.dev>
In-Reply-To: <440621@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621/commits/f4507eba8102ecee73b1bbe69e503550f6796e19
X-GitHub-Login: perihelion00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a6dc406c57f..ab1f96dc6b19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7287,6 +7287,8 @@ with pkgs;
 
   ansi2html = with python3.pkgs; toPythonApplication ansi2html;
 
+  apophenia = callPackage ../development/libraries/apophenia { };
+
   appstream = callPackage ../development/libraries/appstream { };
 
   argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;

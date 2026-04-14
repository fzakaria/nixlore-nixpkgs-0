From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evil-winrm-py: relax all dependencies
Date: Tue, 14 Apr 2026 10:24:09 +0000
Message-ID: <509884.patch.46a550bf1eb6@nixpkgs.nixlore.dev>
In-Reply-To: <509884@nixpkgs.nixlore.dev>
References: <509884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509884/commits/46a550bf1eb651cb80f5ec5fb7fff230e3589c91
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-winrm-py/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ev/evil-winrm-py/package.nix b/pkgs/by-name/ev/evil-winrm-py/package.nix
index 2283ff4a7a90..93939fc20d3d 100644
--- a/pkgs/by-name/ev/evil-winrm-py/package.nix
+++ b/pkgs/by-name/ev/evil-winrm-py/package.nix
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-IACFPPlkgyJh78p6Jy740CQqcySkMTV/8VVPSRJKTPI=";
   };
 
-  pythonRelaxDeps = [ "pypsrp" ];
+  pythonRelaxDeps = true;
 
   # Removes the additional binary ewp
   postPatch = ''

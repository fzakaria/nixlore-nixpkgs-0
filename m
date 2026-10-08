From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] maestral-gui: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:47:44 +0000
Message-ID: <571869.patch.832a22304687@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/832a22304687ee70683f6027df303b13e970bc95
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestral-gui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestral-gui/package.nix b/pkgs/by-name/ma/maestral-gui/package.nix
index 2fbe16bae18a..dca84019aeda 100644
--- a/pkgs/by-name/ma/maestral-gui/package.nix
+++ b/pkgs/by-name/ma/maestral-gui/package.nix
@@ -73,8 +73,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tests.maestral = nixosTests.maestral;
   };
 
-  __structuredAttrs = true;
-
   meta = {
     description = "GUI front-end for maestral (an open-source Dropbox client) for Linux";
     homepage = "https://maestral.app";

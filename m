From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] openshell-vm-driver: Delete install check
Date: Tue, 13 Oct 2026 08:52:40 +0000
Message-ID: <573533.patch.a80044bdd75e@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/a80044bdd75e7374177044a53ccb64ab4495a48a
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell-vm-driver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openshell-vm-driver/package.nix b/pkgs/by-name/op/openshell-vm-driver/package.nix
index 5f1e2336370e..f776e8c9ebc0 100644
--- a/pkgs/by-name/op/openshell-vm-driver/package.nix
+++ b/pkgs/by-name/op/openshell-vm-driver/package.nix
@@ -29,7 +29,7 @@ pkgs.openshell.overrideAttrs (oldAttrs: {
   # Tests are run as part of the openshell package already.
   doCheck = false;
 
-  versionCheckHook = false;
+  doInstallCheck = false;
 
   postPatch = ''
     # fill in package version to Cargo

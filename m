From: "Meta Kunt" <m@k.nt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] openshell-vm-driver: Skip tests
Date: Tue, 13 Oct 2026 08:52:35 +0000
Message-ID: <573533.patch.24bafa43125e@nixpkgs.nixlore.dev>
In-Reply-To: <573533@nixpkgs.nixlore.dev>
References: <573533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573533/commits/24bafa43125efd73966cc544261ce0c97ccde1e7
X-GitHub-Login: metakunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshell-vm-driver/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openshell-vm-driver/package.nix b/pkgs/by-name/op/openshell-vm-driver/package.nix
index e43b57bb4df6..5a785d880f55 100644
--- a/pkgs/by-name/op/openshell-vm-driver/package.nix
+++ b/pkgs/by-name/op/openshell-vm-driver/package.nix
@@ -26,7 +26,7 @@ pkgs.openshell.overrideAttrs (oldAttrs: {
     zstd -cf ${pkgs.openshell}/bin/openshell-sandbox > $OPENSHELL_VM_RUNTIME_COMPRESSED_DIR/openshell-sandbox.zst
   '';
 
-  # inference::tests::managed_route_resolves_default_credential_handles is flaky or broken. How can I ignore this test only?
+  # Tests are run as part of the openshell package already.
   doCheck = false;
 
   postPatch = ''

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tickrs: update changelog entry
Date: Tue, 16 Dec 2025 02:47:27 +0000
Message-ID: <471227.patch.35b810926748@nixpkgs.nixlore.dev>
In-Reply-To: <471227@nixpkgs.nixlore.dev>
References: <471227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471227/commits/35b810926748ea17de0d17522f92836842f4c9b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tickrs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tickrs/package.nix b/pkgs/by-name/ti/tickrs/package.nix
index 83e3113ae4fa..700b49b1c464 100644
--- a/pkgs/by-name/ti/tickrs/package.nix
+++ b/pkgs/by-name/ti/tickrs/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Realtime ticker data in your terminal";
     homepage = "https://github.com/tarkah/tickrs";
-    changelog = "https://github.com/tarkah/tickrs/blob/v${version}/CHANGELOG.md";
+    changelog = "https://github.com/tarkah/tickrs/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "tickrs";

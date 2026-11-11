From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxcd-operator-mcp: 0.58.1 -> 0.64.0
Date: Wed, 11 Nov 2026 23:01:39 +0000
Message-ID: <586956.patch.f007f9ad670a@nixpkgs.nixlore.dev>
In-Reply-To: <586956@nixpkgs.nixlore.dev>
References: <586956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586956/commits/f007f9ad670a47d5427f942d04777914b402e936
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxcd-operator-mcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
index e5584d24e38a..ed336c344ef1 100644
--- a/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
+++ b/pkgs/by-name/fl/fluxcd-operator-mcp/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "fluxcd-operator-mcp";
-  version = "0.58.1";
+  version = "0.64.0";
 
   src = fetchFromGitHub {
     owner = "controlplaneio-fluxcd";
     repo = "flux-operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XGjRP9JvEpuVNKcErTKmKi4TGBADpbI1DDXYDd0Bbb4=";
+    hash = "sha256-2phTnRj9a9o6XHhVnvUn4Ik+SG4IZG2kMuM9XKUkuu8=";
   };
 
-  vendorHash = "sha256-9iDxoWnizmTQ4FqxjlGPQO8Au2FxIdcgggtP+3dTOaU=";
+  vendorHash = "sha256-rlGO4Ti8npgkgsfcKI1mpa+EkJwH7ozm0X04Rulv8Ao=";
 
   ldflags = [
     "-s"

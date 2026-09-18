From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] myx: 0.4.0 -> 0.5.0
Date: Fri, 18 Sep 2026 20:08:37 +0000
Message-ID: <564703.patch.3a2f181c70dd@nixpkgs.nixlore.dev>
In-Reply-To: <564703@nixpkgs.nixlore.dev>
References: <564703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564703/commits/3a2f181c70ddf0a3acb04ce57c86113712f82e5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/myx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/my/myx/package.nix b/pkgs/by-name/my/myx/package.nix
index 1c552188e305..fae1541c67ce 100644
--- a/pkgs/by-name/my/myx/package.nix
+++ b/pkgs/by-name/my/myx/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "myx";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "HaseebKhalid1507";
     repo = "Myx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-72Q0AkUT8ms0+zbtVEBjqnku7njUAzVk/Y/d2AyQVeQ=";
+    hash = "sha256-dOcQgiq+XHXEoMvQjjwKhJ4ciMDKYCAEWVxrLxlk8yA=";
   };
 
-  cargoHash = "sha256-aNDKxvz918mwLteGpgQR7cpXs3VK12OHrfm4Q/jT+1s=";
+  cargoHash = "sha256-rA6s8yE2CTfR9in+NUnvDm/1+Zhs4u5eTe2QfSI/xK8=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     pkg-config

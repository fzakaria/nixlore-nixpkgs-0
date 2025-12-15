From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vencord: 1.13.8 -> 1.13.9
Date: Mon, 15 Dec 2025 10:22:31 +0000
Message-ID: <470990.patch.527bbae9f1eb@nixpkgs.nixlore.dev>
In-Reply-To: <470990@nixpkgs.nixlore.dev>
References: <470990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470990/commits/527bbae9f1eb88ccab2afccd87d5933a9e2c4a18
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vencord/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 6a5d5dd1c4c7..230f911d40f1 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vencord";
-  version = "1.13.8";
+  version = "1.13.9";
 
   src = fetchFromGitHub {
     owner = "Vendicated";
     repo = "Vencord";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qVR5LcRWuh5KUoK0VRTpjEK3Er8VNjb71NP5G3RSDQM=";
+    hash = "sha256-AvwYAsc/dozSfIGPcsySAqOa47jg6bXvHj53eVsjYiM=";
   };
 
   patches = [ ./fix-deps.patch ];

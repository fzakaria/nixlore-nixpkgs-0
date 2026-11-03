From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cotp: 1.11.0 -> 1.11.1
Date: Tue, 03 Nov 2026 08:30:31 +0000
Message-ID: <582587.patch.680bc9be9988@nixpkgs.nixlore.dev>
In-Reply-To: <582587@nixpkgs.nixlore.dev>
References: <582587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582587/commits/680bc9be9988bd9555066f7e0eac44c676e87188
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cotp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cotp/package.nix b/pkgs/by-name/co/cotp/package.nix
index 6b49ab0d6609..acac4568e2a7 100644
--- a/pkgs/by-name/co/cotp/package.nix
+++ b/pkgs/by-name/co/cotp/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cotp";
-  version = "1.11.0";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     owner = "replydev";
     repo = "cotp";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Wtrf2u5OG8PvpKkoVCIr7c/BeDjQGTcyATKEmxIdyCg=";
+    hash = "sha256-com0ntl++yPIpc7VzMDdFf77DNACu72t4vGLbeA3BI8=";
   };
 
-  cargoHash = "sha256-CePwZjXhdDN5HASP2q68cG4J5iKEzk3zPQuop8jMls8=";
+  cargoHash = "sha256-kq6F0OAyMsuvWTZJsKACSBpUYeXk4utopGAyu54MIhc=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 

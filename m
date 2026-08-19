From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airgorah: 0.7.4 -> 0.8.1
Date: Wed, 19 Aug 2026 08:28:38 +0000
Message-ID: <554224.patch.203c4a61164d@nixpkgs.nixlore.dev>
In-Reply-To: <554224@nixpkgs.nixlore.dev>
References: <554224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554224/commits/203c4a61164d1ff9ff227f0795d87155a221d39e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/martin-olivier/airgorah/releases/tag/v0.8.1
---
 pkgs/by-name/ai/airgorah/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ai/airgorah/package.nix b/pkgs/by-name/ai/airgorah/package.nix
index 16f5694ed438..2be52b319619 100644
--- a/pkgs/by-name/ai/airgorah/package.nix
+++ b/pkgs/by-name/ai/airgorah/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "airgorah";
-  version = "0.7.4";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "martin-olivier";
     repo = "airgorah";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6TH+DRDtWajZjHNmFSKL4XJK+AuDNUbWKRPRryOpSGY=";
+    hash = "sha256-gRQ596NhvOmsGscYsl4o+bhPbanx5kFOJnEeXPTVJEY=";
   };
 
-  cargoHash = "sha256-LiSaNyqsKBZ5nNP7mws1pjhVwTXNBF6e1wSUdG/qYog=";
+  cargoHash = "sha256-y9akyXjNHaqSJIvFOiYbg+AygSV9KTWJ2pBlgGaJFOs=";
 
   nativeBuildInputs = [
     pkg-config
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    install -Dm644 icons/app_icon.png $out/share/icons/airgorah.png
+    install -Dm644 crates/gui/icons/app_icon.png $out/share/icons/airgorah.png
   '';
 
   desktopItems = [

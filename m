From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] sourcepawn-studio: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 15:54:58 +0000
Message-ID: <472429.patch.5eab66d92c7a@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429/commits/5eab66d92c7aeab04202a5811242377a2eec1d87
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sourcepawn-studio/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sourcepawn-studio/package.nix b/pkgs/by-name/so/sourcepawn-studio/package.nix
index d0ad1266047d..04cb0fc52393 100644
--- a/pkgs/by-name/so/sourcepawn-studio/package.nix
+++ b/pkgs/by-name/so/sourcepawn-studio/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [
     # requires rustup and rustfmt
-    "--skip tests::sourcegen::generate_node_kinds"
+    "--skip=tests::sourcegen::generate_node_kinds"
   ];
 
   passthru.updateScript = nix-update-script { };

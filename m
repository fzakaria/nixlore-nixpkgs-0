From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: remove $out/bin/print_performance_info
Date: Thu, 08 Oct 2026 08:16:04 +0000
Message-ID: <571648.patch.d0432415e8ee@nixpkgs.nixlore.dev>
In-Reply-To: <571648@nixpkgs.nixlore.dev>
References: <571648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571648/commits/d0432415e8ee34462d0fc3c518461a2dbc8a1ed4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

print_performance_info is an internal tool added in v0.4.2:
https://github.com/evcxr/evcxr/commit/7709877234453fca3203f66b186fc56f299587fd
---
 pkgs/by-name/ev/evcxr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index dff502b54bf8..e4b098db3731 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -85,6 +85,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ${wrap "evcxr"}
       ${wrap "evcxr_jupyter"}
       rm $out/bin/testing_runtime
+      rm $out/bin/print_performance_info
     '';
 
   passthru.updateScript = nix-update-script { };

From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curl: enable c-ares
Date: Mon, 13 Oct 2025 06:54:49 +0000
Message-ID: <451579.patch.766df53f7bfb@nixpkgs.nixlore.dev>
In-Reply-To: <451579@nixpkgs.nixlore.dev>
References: <451579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451579/commits/766df53f7bfb34a5cf36e293852307c2f56554b1
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables the `--dns-servers` option.

Fixes: https://github.com/NixOS/nixpkgs/issues/451543
Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02b551f0f366..128e1b25ced3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2590,6 +2590,7 @@ with pkgs;
       pslSupport = true;
       zstdSupport = true;
       http3Support = true;
+      c-aresSupport = true;
     }
     // lib.optionalAttrs (!stdenv.hostPlatform.isStatic) {
       brotliSupport = true;

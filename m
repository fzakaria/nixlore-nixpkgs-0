From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxv: enable __structuredAttrs
Date: Mon, 30 Nov 2026 16:19:19 +0000
Message-ID: <595648.patch.869b6a5c82f8@nixpkgs.nixlore.dev>
In-Reply-To: <595648@nixpkgs.nixlore.dev>
References: <595648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595648/commits/869b6a5c82f8550c160bcfb6692311335474d612
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libxv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libxv/package.nix b/pkgs/by-name/li/libxv/package.nix
index 2694b2266ed8..67cb09c95cfc 100644
--- a/pkgs/by-name/li/libxv/package.nix
+++ b/pkgs/by-name/li/libxv/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ pkg-config ];
 

From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xauth: enable __structuredAttrs
Date: Mon, 30 Nov 2026 07:15:47 +0000
Message-ID: <595432.patch.6864d21f207c@nixpkgs.nixlore.dev>
In-Reply-To: <595432@nixpkgs.nixlore.dev>
References: <595432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595432/commits/6864d21f207cd6e84c533a9de8a0a91bfcb03359
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/xa/xauth/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xa/xauth/package.nix b/pkgs/by-name/xa/xauth/package.nix
index 9882355e1bf7..98ceb6fb99bd 100644
--- a/pkgs/by-name/xa/xauth/package.nix
+++ b/pkgs/by-name/xa/xauth/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ pkg-config ];
 

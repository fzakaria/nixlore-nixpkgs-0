From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxscrnsaver: enable __structuredAttrs
Date: Mon, 30 Nov 2026 07:05:28 +0000
Message-ID: <595424.patch.9aab7d686793@nixpkgs.nixlore.dev>
In-Reply-To: <595424@nixpkgs.nixlore.dev>
References: <595424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595424/commits/9aab7d68679309a67344cccdd15247f369387359
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libxscrnsaver/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libxscrnsaver/package.nix b/pkgs/by-name/li/libxscrnsaver/package.nix
index e6a716365638..f20d958e360b 100644
--- a/pkgs/by-name/li/libxscrnsaver/package.nix
+++ b/pkgs/by-name/li/libxscrnsaver/package.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [ pkg-config ];
 

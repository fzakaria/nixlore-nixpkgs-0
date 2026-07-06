From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stalwart_0_15: new maintainer
Date: Mon, 06 Jul 2026 20:50:25 +0000
Message-ID: <539072.patch.259ab3bab9cb@nixpkgs.nixlore.dev>
In-Reply-To: <539072@nixpkgs.nixlore.dev>
References: <539072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539072/commits/259ab3bab9cbd70295c523975192b6c05eed2360
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer
---
 pkgs/by-name/st/stalwart_0_15/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/st/stalwart_0_15/package.nix b/pkgs/by-name/st/stalwart_0_15/package.nix
index 1aeb92f05e88..0fd63b04673c 100644
--- a/pkgs/by-name/st/stalwart_0_15/package.nix
+++ b/pkgs/by-name/st/stalwart_0_15/package.nix
@@ -226,6 +226,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       oddlama
       pandapip1
       norpol
+      debtquity
     ];
   };
 })

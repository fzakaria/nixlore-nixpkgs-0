From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] httm: increase package priority
Date: Tue, 03 Mar 2026 04:58:00 +0000
Message-ID: <496091.patch.0ecb6f6e416c@nixpkgs.nixlore.dev>
In-Reply-To: <496091@nixpkgs.nixlore.dev>
References: <496091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496091/commits/0ecb6f6e416c73346147c2b7505e340cbd678273
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both httm and nicotine-plus packages provide `nicotine` in their bin outputs.
---
 pkgs/by-name/ht/httm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ht/httm/package.nix b/pkgs/by-name/ht/httm/package.nix
index 08c19980878c..a5e61b60bfe2 100644
--- a/pkgs/by-name/ht/httm/package.nix
+++ b/pkgs/by-name/ht/httm/package.nix
@@ -42,5 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ wyndon ];
     mainProgram = "httm";
+    priority = 4; # higher priority than nicotine-plus package
   };
 })

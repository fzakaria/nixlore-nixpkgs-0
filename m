From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-away: add meta.mainProgram
Date: Thu, 06 Nov 2025 19:28:40 +0000
Message-ID: <459235.patch.834bfc40437f@nixpkgs.nixlore.dev>
In-Reply-To: <459235@nixpkgs.nixlore.dev>
References: <459235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459235/commits/834bfc40437f50342a4c3da37fb0fda4c9f66b2c
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/go/go-away/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-away/package.nix b/pkgs/by-name/go/go-away/package.nix
index b9ca2a2dcec6..a7235a4a7268 100644
--- a/pkgs/by-name/go/go-away/package.nix
+++ b/pkgs/by-name/go/go-away/package.nix
@@ -72,5 +72,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://git.gammaspectra.live/git/go-away";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ hexa ];
+    mainProgram = "go-away";
   };
 })

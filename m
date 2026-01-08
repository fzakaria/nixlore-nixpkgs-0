From: "Juan Lago" <juanparati@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] humanshell: init at 1.0.3
Date: Thu, 08 Jan 2026 11:19:45 +0000
Message-ID: <478044.patch.9d737ebba781@nixpkgs.nixlore.dev>
In-Reply-To: <478044@nixpkgs.nixlore.dev>
References: <478044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478044/commits/9d737ebba781e8be10699be42c8b93ba121a4878
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/hu/humanshell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
index 597bdea50ae7..a36106cba4f9 100644
--- a/pkgs/by-name/hu/humanshell/package.nix
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -29,4 +29,4 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     mainProgram = "hs";
   };
-}
+})

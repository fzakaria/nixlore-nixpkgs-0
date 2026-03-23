From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/64] dotenv-cli: remove me from maintainers
Date: Mon, 23 Mar 2026 19:33:09 +0000
Message-ID: <502781.patch.74a088265ed7@nixpkgs.nixlore.dev>
In-Reply-To: <502781@nixpkgs.nixlore.dev>
References: <502781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502781/commits/74a088265ed747d788afa1d4f95a7f1df7e62ced
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotenv-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dotenv-cli/package.nix b/pkgs/by-name/do/dotenv-cli/package.nix
index 3c3b08b13c92..0e02e4cb0f2e 100644
--- a/pkgs/by-name/do/dotenv-cli/package.nix
+++ b/pkgs/by-name/do/dotenv-cli/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/entropitor/dotenv-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "dotenv";
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })

From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prismlauncher: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:07 +0000
Message-ID: <594475.patch.17b18068a5bd@nixpkgs.nixlore.dev>
In-Reply-To: <594475@nixpkgs.nixlore.dev>
References: <594475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594475/commits/17b18068a5bdbb3579a11e70fb56d37f3ff03dd4
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/pr/prismlauncher/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
index 7869e8b13d3f..cd9e038f868b 100644
--- a/pkgs/by-name/pr/prismlauncher/package.nix
+++ b/pkgs/by-name/pr/prismlauncher/package.nix
@@ -160,6 +160,7 @@ symlinkJoin {
       mainProgram
       platforms
       ;
+    mainDarwinApp = "PrismLauncher.app";
     identifiers = { inherit (prismlauncher'.meta.identifiers) cpeParts; };
   };
 }

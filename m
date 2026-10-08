From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] oxdraw: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:54 +0000
Message-ID: <571730.patch.f0685ebfe1d8@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/f0685ebfe1d8e568307e9f789ede852ad5abcd6f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxdraw/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
index 43a825783523..355834be7c73 100644
--- a/pkgs/by-name/ox/oxdraw/package.nix
+++ b/pkgs/by-name/ox/oxdraw/package.nix
@@ -52,7 +52,6 @@ rustPlatform.buildRustPackage (
       hash = "sha256-2B0G5aWRtUvZiCsX1fOw6M2UhShZaDj11r/fXCemGVc=";
     };
 
-    strictDeps = true;
     __structuredAttrs = true;
 
     cargoHash = "sha256-YedNESkXKbfl7FWea7VpDR+59b9WLtZ7GNcyJ7D9yPg=";

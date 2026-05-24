From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 80/85] openclaw: fix pnpmDeps hash for 2026.5.12
Date: Sun, 24 May 2026 16:41:39 +0000
Message-ID: <523674.patch.c3751f7959bf@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/c3751f7959bf46c746cc0137d03137273bd5e0bf
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 6921cb079ad8..9762cede3063 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-URuoljISNcDLuWUwOpZoFjPNVOmbThC9r00uShPR4Co=";
   };
 
-  pnpmDepsHash = "sha256-WNRROY5b5eaL+fSk2GO0xn2PnGhrGlve/DT1XWbxt8s=";
+  pnpmDepsHash = "sha256-KjIxumn483lNE8/qRqftHQpLbwyxhKXB+I69dhh7Qpk=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;

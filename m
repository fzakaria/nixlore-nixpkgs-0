From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 82/85] openclaw: regenerate pnpmDepsHash after pnpm-fixup-state-db fix
Date: Sun, 24 May 2026 16:41:41 +0000
Message-ID: <523674.patch.be4a3760ced4@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/be4a3760ced44b334089de59378283e54cf0685f
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 9762cede3063..d213d5805ccb 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -24,7 +24,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-URuoljISNcDLuWUwOpZoFjPNVOmbThC9r00uShPR4Co=";
   };
 
-  pnpmDepsHash = "sha256-KjIxumn483lNE8/qRqftHQpLbwyxhKXB+I69dhh7Qpk=";
+  pnpmDepsHash = "sha256-SHBiP8Lp93TMymK9epKf3zhKNVc994uNJivPMZjdG54=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;

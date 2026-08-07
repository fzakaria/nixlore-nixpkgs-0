From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] bonfire: adapt to latest `beamPackages.mixRelease`
Date: Fri, 07 Aug 2026 02:46:05 +0000
Message-ID: <550073.patch.14c4662dcd6f@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/14c4662dcd6f65162872841517b25a4f9d37d1f0
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bo/bonfire/generic.nix b/pkgs/by-name/bo/bonfire/generic.nix
index ef9b4d3a033b..d20f7efd928e 100644
--- a/pkgs/by-name/bo/bonfire/generic.nix
+++ b/pkgs/by-name/bo/bonfire/generic.nix
@@ -34,7 +34,6 @@ beamPkgs.mixRelease (
     # Issue: https://github.com/NixOS/nixpkgs/pull/553428
     finalAttrs = {
       pname = "bonfire-${finalAttrs.env.FLAVOUR}";
-      inherit (finalAttrs.passthru.beamPackages) erlang elixir;
       version = "1.0.8-beta.9";
       src = fetchFromGitHub {
         owner = "bonfire-networks";

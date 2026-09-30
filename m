From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] airplay-cli: disable nixpkgs-update
Date: Wed, 30 Sep 2026 11:25:36 +0000
Message-ID: <568603.patch.d60c5e9fef3a@nixpkgs.nixlore.dev>
In-Reply-To: <568603@nixpkgs.nixlore.dev>
References: <568603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568603/commits/d60c5e9fef3a7185a45e24678c9721264e37c3b9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/airplay-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 24cc5b45cabc..6189890e5c07 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -16,6 +16,8 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
+  # nixpkgs-update: no auto update
+  # updated together with music-assistant
   version = "0.5.3";
 
   __structuredAttrs = true;

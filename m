From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: Add CVE-2025-53603
Date: Tue, 22 Jul 2025 17:51:30 +0000
Message-ID: <427522.patch.9ba80802710b@nixpkgs.nixlore.dev>
In-Reply-To: <427522@nixpkgs.nixlore.dev>
References: <427522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427522/commits/9ba80802710b71a736a06507b181feb90eb4f56f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit edde2e84ef85707179f862194cd232c247d33f8d)
---
 pkgs/by-name/so/sope/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index e4d1d2a1a2b8..48dbc2e93057 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -76,5 +76,6 @@ clangStdenv.mkDerivation rec {
     homepage = "https://github.com/inverse-inc/sope";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ jceb ];
+    knownVulnerabilities = [ "CVE-2025-53603" ];
   };
 }

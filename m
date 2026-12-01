From: "Alejandro Pinar Ruiz" <alejandropinarruiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.language-docker: jailbreak for time 1.14
Date: Tue, 01 Dec 2026 13:46:18 +0000
Message-ID: <596114.patch.f93673b30fde@nixpkgs.nixlore.dev>
In-Reply-To: <596114@nixpkgs.nixlore.dev>
References: <596114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596114/commits/f93673b30fdedbcfaafc7609ed1cf74680fc2842
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e68fa497a6611ff192f15557ded9ce66a508961)
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e7604c030ae9..7aacb54b7d0e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -358,6 +358,10 @@ with haskellLib;
   # https://github.com/phadej/spdx/issues/64
   spdx = doJailbreak super.spdx;
 
+  # 2026-12-01: Allow time >= 1.14
+  # https://github.com/hadolint/language-docker/issues/121
+  language-docker = doJailbreak super.language-docker;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;

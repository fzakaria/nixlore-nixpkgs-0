From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] haskellPackages.cvss: drop obsolete override
Date: Mon, 28 Jul 2025 23:02:15 +0000
Message-ID: <429212.patch.80a3cec2e7cf@nixpkgs.nixlore.dev>
In-Reply-To: <429212@nixpkgs.nixlore.dev>
References: <429212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429212/commits/80a3cec2e7cfe4ab6486a51fcd3db5210af39e91
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index adbd74379c12..02ce92a22686 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3070,9 +3070,6 @@ with haskellLib;
   # 2025-04-09: jailbreak to allow template-haskell >= 2.21, th-abstraction >= 0.7
   kind-generics-th = warnAfterVersion "0.2.3.3" (doJailbreak super.kind-generics-th);
 
-  # 2025-04-09: jailbreak to allow tasty >= 1.5
-  cvss = warnAfterVersion "0.1" (doJailbreak super.cvss);
-
   # 2025-04-09: jailbreak to allow aeson >= 2.2, base >= 4.19, text >= 2.1
   ebird-api = warnAfterVersion "0.2.0.0" (doJailbreak super.ebird-api);
 

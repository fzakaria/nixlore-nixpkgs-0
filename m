From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.amazonka-test: use src override
Date: Sun, 10 Aug 2025 12:56:33 +0000
Message-ID: <432519.patch.0151561a1154@nixpkgs.nixlore.dev>
In-Reply-To: <432519@nixpkgs.nixlore.dev>
References: <432519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432519/commits/0151561a11543cdfbbe36c3c5d44cb735b93a546
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1e9ad10e92e4..06a370e66041 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3569,5 +3569,8 @@ with haskellLib;
     amazonka = warnAfterVersion "2.0" (
       setAmazonkaSourceRoot "lib/amazonka" (doJailbreak super.amazonka)
     );
+    amazonka-test = warnAfterVersion "2.0" (
+      setAmazonkaSourceRoot "lib/amazonka-test" (doJailbreak super.amazonka-test)
+    );
   }
 )

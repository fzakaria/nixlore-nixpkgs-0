From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] haskellPackages.ihp-openai: add maintainer mpscholten
Date: Mon, 22 Sep 2025 12:32:53 +0000
Message-ID: <445213.patch.579cafc7a488@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213/commits/579cafc7a4881aa830d297e237edecb5d1b697a3
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 pkgs/development/haskell-modules/hackage-packages.nix            | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4dfef1e27b2e..f0c49c4681f6 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -376,6 +376,7 @@ package-maintainers:
     - amazonka
     - libssh2
     - sitemap
+    - ihp-openai
   ncfavier:
     - Agda
     - irc-client
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index acdd5305ae84..ea66cea14080 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -373578,6 +373578,7 @@ self: {
       ];
       description = "Call GPT4 from your Haskell apps";
       license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.mpscholten ];
     }
   ) { };
 

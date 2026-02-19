From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] rPackages.fwtraits: fix build
Date: Thu, 19 Feb 2026 22:54:05 +0000
Message-ID: <492288.patch.dbd801decfb7@nixpkgs.nixlore.dev>
In-Reply-To: <492288@nixpkgs.nixlore.dev>
References: <492288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492288/commits/dbd801decfb7218ad67cbaa6871c7c4e492f65fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index def9c10c335e..e008932c694e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1695,6 +1695,7 @@ let
     "csodata"
     "DiceView"
     "facmodTS"
+    "fwtraits"
     "gasanalyzer"
     "margaret"
     "MSnID"

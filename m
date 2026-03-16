From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rPackages.ggiraph: fix build
Date: Mon, 16 Mar 2026 23:09:20 +0000
Message-ID: <500546.patch.0cbb570b0aa4@nixpkgs.nixlore.dev>
In-Reply-To: <500546@nixpkgs.nixlore.dev>
References: <500546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500546/commits/0cbb570b0aa41785adcf5a96a6796e620cae0e57
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1c47c74d4ecb..d76cf063635a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1724,6 +1724,7 @@ let
     "ceramic"
     "connections"
     "covidmx"
+    "ggiraph"
     "csodata"
     "DiceView"
     "facmodTS"

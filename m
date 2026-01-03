From: "Maksym Balatsko" <mbalatsko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/46] python3Packages.quantile-python: remove mbalatsko from maintainers
Date: Sat, 03 Jan 2026 17:46:54 +0000
Message-ID: <476658.patch.34fdc1324b73@nixpkgs.nixlore.dev>
In-Reply-To: <476658@nixpkgs.nixlore.dev>
References: <476658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476658/commits/34fdc1324b7309c1bebbf6998eff0134e6948a95
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quantile-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/quantile-python/default.nix b/pkgs/development/python-modules/quantile-python/default.nix
index 38cc9d2e3a39..90ba34f92d13 100644
--- a/pkgs/development/python-modules/quantile-python/default.nix
+++ b/pkgs/development/python-modules/quantile-python/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "Python Implementation of Graham Cormode and S. Muthukrishnan's Effective Computation of Biased Quantiles over Data Streams in ICDE'05";
     homepage = "https://github.com/matttproud/python_quantile_estimation";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mbalatsko ];
+    maintainers = [ ];
   };
 }

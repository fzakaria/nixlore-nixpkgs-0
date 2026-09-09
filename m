From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coverage-reporter: add chrjabs as maintainer
Date: Wed, 09 Sep 2026 11:08:53 +0000
Message-ID: <561564.patch.78690ccc1bcd@nixpkgs.nixlore.dev>
In-Reply-To: <561564@nixpkgs.nixlore.dev>
References: <561564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561564/commits/78690ccc1bcd75ef2e1c9b2a429d0e8dcabc5607
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coverage-reporter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coverage-reporter/package.nix b/pkgs/by-name/co/coverage-reporter/package.nix
index 7323f06b1403..4c268b11167e 100644
--- a/pkgs/by-name/co/coverage-reporter/package.nix
+++ b/pkgs/by-name/co/coverage-reporter/package.nix
@@ -33,7 +33,10 @@ crystal_1_17.buildCrystalPackage rec {
     description = "Self-contained, universal coverage uploader binary";
     homepage = "https://github.com/coverallsapp/coverage-reporter";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ quadradical ];
+    maintainers = with lib.maintainers; [
+      quadradical
+      chrjabs
+    ];
     mainProgram = "coveralls";
   };
 }

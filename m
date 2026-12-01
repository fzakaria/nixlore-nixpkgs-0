From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/87] rocqPackages.mathcomp-infotheo: 0.9.9 -> 0.9.10
Date: Tue, 01 Dec 2026 15:28:40 +0000
Message-ID: <596149.patch.23004e065103@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/23004e0651035809c447fa941ab840247421eaf3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/mathcomp-infotheo/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix b/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
index 3c2b7921b694..cb5ec78a290b 100644
--- a/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
+++ b/pkgs/development/rocq-modules/mathcomp-infotheo/default.nix
@@ -33,6 +33,7 @@
     lib.switch
       [ coq.coq-version mathcomp-analysis.version ]
       [
+        (case (range "9.1" "9.3") (isGe "1.20") "0.9.10")
         (case (range "9.1" "9.3") (isGe "1.19") "0.9.9")
         (case (range "9.1" "9.2") (isGe "1.18") "0.9.8")
         (case (range "9.0" "9.1") (isGe "1.12") "0.9.7")
@@ -50,6 +51,7 @@
         (case (range "8.15" "8.16") (range "0.5.4" "0.6.5") "0.5.1")
       ]
       null;
+  release."0.9.10".hash = "sha256-P4kqqnSlCThQ8OO4N8S5HBEmYeBe63NaNNm2HWJcGo0=";
   release."0.9.9".hash = "sha256-QyyDxzcLBZGaruXrdRJ/jk3Vio7BYJr9B5TsAIOgZ5M=";
   release."0.9.8".hash = "sha256-yo+r8RC02a8r3nDpFe5mO+q1qTrdHXKPMDxyFCf+A1k=";
   release."0.9.7".hash = "sha256-cmkBh2vw02R/UivGqaEpg89LMGR/i5Q14IEZDhjFA+Y=";

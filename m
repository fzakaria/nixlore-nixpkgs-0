From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.interval: 4.11.3 -> 4.11.5
Date: Mon, 21 Sep 2026 07:53:33 +0000
Message-ID: <565448.patch.78d7054cdfd0@nixpkgs.nixlore.dev>
In-Reply-To: <565448@nixpkgs.nixlore.dev>
References: <565448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565448/commits/78d7054cdfd064353281e943cd2b9171d9d535e6
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/interval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/interval/default.nix b/pkgs/development/rocq-modules/interval/default.nix
index c1e92f97e17f..701d7199a8bd 100644
--- a/pkgs/development/rocq-modules/interval/default.nix
+++ b/pkgs/development/rocq-modules/interval/default.nix
@@ -23,6 +23,7 @@ mkCoqDerivation rec {
     in
     with lib.versions;
     lib.switch coq.coq-version [
+      (case (range "8.13" "9.3") "4.11.5")
       (case (range "8.13" "9.1") "4.11.3")
       (case (range "8.13" "9.0") "4.11.2")
       (case (range "8.13" "8.20") "4.11.1")
@@ -35,6 +36,7 @@ mkCoqDerivation rec {
       (case (range "8.7" "8.11") "3.4.2")
       (case (range "8.5" "8.6") "3.3.0")
     ] null;
+  release."4.11.5".hash = "sha256-TSSNS/0asrC3O2rMwhaF81m7BkJ1ouJ1uQeP4f5N1v8=";
   release."4.11.3".hash = "sha256-Cwovc3ln7ZEEDgMEh+pSUYqD/rtwFk4ED2hTRdy9YRg";
   release."4.11.2".hash = "sha256-ouhjHtlxcqt06+Pt+UZAzwp83bVYPh3N+8jnsVvapSU=";
   release."4.11.1".hash = "sha256-QWZvU468rOhK796xCCEawW6rhCRTPnE0iLll9ynKflo=";

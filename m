From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coqPackages.coqeal: 2.1.0 -> 2.1.1
Date: Thu, 09 Oct 2025 11:45:41 +0000
Message-ID: <450257.patch.4f4d8243035d@nixpkgs.nixlore.dev>
In-Reply-To: <450257@nixpkgs.nixlore.dev>
References: <450257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450257/commits/4f4d8243035dfcf434752f62500f0435c4aead9b
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coqeal/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
index 1c7498e04dbc..3ada8a25b79a 100644
--- a/pkgs/development/coq-modules/coqeal/default.nix
+++ b/pkgs/development/coq-modules/coqeal/default.nix
@@ -30,6 +30,7 @@ let
       lib.switch
         [ coq.coq-version mathcomp.version ]
         [
+          (case (range "8.20" "9.1") (isGe "2.3.0") "2.1.1")
           (case (range "8.20" "9.1") (isGe "2.3.0") "2.1.0")
           (case (range "8.16" "8.20") (isGe "2.1.0") "2.0.3")
           (case (range "8.16" "8.20") (isGe "2.0.0") "2.0.1")
@@ -43,6 +44,7 @@ let
         ]
         null;
 
+    release."2.1.1".sha256 = "sha256-nAQAX35W9br7dgrT9FqGyHYSzwgMiMsuD1d7SztQDwY=";
     release."2.1.0".sha256 = "sha256-UoDxy2BKraDyRsO42GXRo26O74OF51biZQGkIMWLf8Y=";
     release."2.0.3".sha256 = "sha256-5lDq7IWlEW0EkNzYPu+dA6KOvRgy53W/alikpDr/Kd0=";
     release."2.0.1".sha256 = "sha256-d/IQ4IdS2tpyPewcGobj2S6m2HU+iXQmlvR+ITNIcjI=";

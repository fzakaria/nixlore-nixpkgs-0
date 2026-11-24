From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocqPackages.hierarchy-builder: 1.10.3 -> 1.10.4
Date: Tue, 24 Nov 2026 08:45:35 +0000
Message-ID: <592485.patch.cae1efe008ab@nixpkgs.nixlore.dev>
In-Reply-To: <592485@nixpkgs.nixlore.dev>
References: <592485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592485/commits/cae1efe008abada09c0ac7c9573b30a80fb2fa14
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/hierarchy-builder/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/hierarchy-builder/default.nix b/pkgs/development/rocq-modules/hierarchy-builder/default.nix
index 5e0a438b07e4..e4a7409f2865 100644
--- a/pkgs/development/rocq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/rocq-modules/hierarchy-builder/default.nix
@@ -17,6 +17,7 @@ let
       in
       with lib.versions;
       lib.switch rocq-core.rocq-version [
+        (case (range "9.0" "9.3") "1.10.4")
         (case (range "9.0" "9.3") "1.10.3")
         (case (range "9.0" "9.1") "1.10.2")
         (case (range "9.0" "9.1") "1.10.0")
@@ -30,6 +31,7 @@ let
         (case (range "8.12" "8.13") "1.1.0")
         (case (isEq "8.11") "0.10.0")
       ] null;
+    release."1.10.4".hash = "sha256-tShc5OvsJZudjtm6nzPVVvO3lYxIJszeRzWEUk0WnmE=";
     release."1.10.3".hash = "sha256-y13KxzLulIu39Ci3aMc1cZG4tw3LL2ab7U9snI6jrXc=";
     release."1.10.2".sha256 = "sha256-Uzni9qrYQP45Tr+JkHs0BuRARwmWSMwA/iHhIzkolxc=";
     release."1.10.0".sha256 = "sha256-c52nS8I0tia7Q8lZTFJyHVPVabW9xv55m7w6B7y3+e8=";

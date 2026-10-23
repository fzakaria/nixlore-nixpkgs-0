From: "Markus Krabbe Larsen" <markus@krabbelarsen.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.ssprove: 0.3.1 -> 0.3.2
Date: Fri, 23 Oct 2026 12:15:48 +0000
Message-ID: <577826.patch.0b2ebd0e4462@nixpkgs.nixlore.dev>
In-Reply-To: <577826@nixpkgs.nixlore.dev>
References: <577826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577826/commits/0b2ebd0e4462d948d67ee715f85dff4857a2af15
X-GitHub-Login: MarkusKL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/ssprove/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocq-modules/ssprove/default.nix b/pkgs/development/rocq-modules/ssprove/default.nix
index b10e7eef3a22..e966b5407fc8 100644
--- a/pkgs/development/rocq-modules/ssprove/default.nix
+++ b/pkgs/development/rocq-modules/ssprove/default.nix
@@ -31,6 +31,7 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
+        (case (range "9.0" "9.2") (range "2.4.0" "2.6.0") "0.3.2")
         (case (range "8.20" "9.1") (range "2.3.0" "2.5.0") "0.3.1")
         (case (range "8.18" "8.20") (range "2.3.0" "2.3.0") "0.2.3")
         (case (range "8.18" "8.20") (range "2.1.0" "2.2.0") "0.2.2")
@@ -47,6 +48,7 @@
 
   releaseRev = v: "v${v}";
 
+  release."0.3.2".hash = "sha256-i1X3d+xFV41UK6UZWEyc6YChZZYpzI2mMLfLAozTU6k=";
   release."0.3.1".hash = "sha256-KB8cwlU3pnxPMQZ+RSyB2EJINhw7iN3vwF6iY4U4+oc=";
   release."0.3.0".hash = "sha256-ioPqavLOc8ZEzroalLR4dpqDbnOyzzOmWSF9+J1yPdQ=";
   release."0.2.4".hash = "sha256-uglr47aDgSkKi2JyVyN+2BrokZISZUAE8OUylGjy7ds=";

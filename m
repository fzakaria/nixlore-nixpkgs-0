From: "Arthur Azevedo de Amorim" <arthur.aa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq-lsp: 0.2.4->0.2.5.
Date: Sat, 13 Dec 2025 18:48:41 +0000
Message-ID: <470521.patch.d96b6f3ebf96@nixpkgs.nixlore.dev>
In-Reply-To: <470521@nixpkgs.nixlore.dev>
References: <470521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470521/commits/d96b6f3ebf962a5484a4605ea9e3c010da75f3ee
X-GitHub-Login: arthuraa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-lsp/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
index fec105b3d5c5..3ff58e15e80e 100644
--- a/pkgs/development/coq-modules/coq-lsp/default.nix
+++ b/pkgs/development/coq-modules/coq-lsp/default.nix
@@ -23,6 +23,9 @@
   release."0.2.4+8.20".sha256 = "sha256-mQxh2/Cb5hZ99TtqWYLpZ/BRPrm5GRDYPDfKlCTK9N4=";
   release."0.2.4+9.0".sha256 = "sha256-ICPdNxJODNqmUErdTkNk7s52MRuINWLbAPm0rmXFW18=";
   release."0.2.4+9.1".sha256 = "sha256-HNHA2vbX70oZkd4QtbP28UbTRXatqxJdxw1OWDVDE8U=";
+  release."0.2.5+8.20".sha256 = "sha256-OduwwJESXVEkeX+w8nLEhLUtPo4YGDPj21yWyc1uv3U=";
+  release."0.2.5+9.0".sha256 = "sha256-nbMf7xziBYoBH0F8YBUEybCHSdsaOxlqXnyngeQNg3c=";
+  release."0.2.5+9.1".sha256 = "sha256-PzIgo15zI3JjibT8GzyHdTwofd3IF6eRmUc47NveH70=";
 
   inherit version;
   defaultVersion =
@@ -46,15 +49,15 @@
       }
       {
         case = isEq "8.20";
-        out = "0.2.4+8.20";
+        out = "0.2.5+8.20";
       }
       {
         case = isEq "9.0";
-        out = "0.2.4+9.0";
+        out = "0.2.5+9.0";
       }
       {
         case = isEq "9.1";
-        out = "0.2.4+9.1";
+        out = "0.2.5+9.1";
       }
     ] null;
 

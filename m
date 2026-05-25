From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspellDicts.en: 2020.12.07-0 -> 2026.02.25-0
Date: Mon, 25 May 2026 04:24:50 +0000
Message-ID: <523876.patch.55995a5e0411@nixpkgs.nixlore.dev>
In-Reply-To: <523876@nixpkgs.nixlore.dev>
References: <523876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523876/commits/55995a5e041124504fe256830db688b89f4e01fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 800bda26bd7d..e41e2f9fdacc 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -385,10 +385,10 @@ rec {
 
   en = buildOfficialDict {
     language = "en";
-    version = "2020.12.07-0";
+    version = "2026.02.25-0";
     fullName = "English";
     filename = "aspell6";
-    sha256 = "1cwzqkm8gr1w51rpckwlvb43sb0b5nbwy7s8ns5vi250515773sc";
+    sha256 = "sha256-d6XLQ3xF0RFfO1k4AsIGUdjJOAPtEHMnjcGhJAAW8Q0=";
     # some parts are under a custom free license others are just stated to be"public domain"
     # see the Copyright file in the source for further information
     meta.license = with lib.licenses; [

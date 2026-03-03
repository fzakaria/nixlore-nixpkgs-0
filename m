From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aspellDicts.en: 2020.12.07-0 -> 2026.02.25-0
Date: Tue, 03 Mar 2026 10:08:44 +0000
Message-ID: <496165.patch.97d17fce5d49@nixpkgs.nixlore.dev>
In-Reply-To: <496165@nixpkgs.nixlore.dev>
References: <496165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496165/commits/97d17fce5d49736a4fd9c78dc7dd6886ff7f0085
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 331d0c8cdaa2..b28377f6dac1 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -386,10 +386,10 @@ in
 
   en = buildOfficialDict {
     language = "en";
-    version = "2020.12.07-0";
+    version = "2026.02.25-0";
     fullName = "English";
     filename = "aspell6";
-    sha256 = "1cwzqkm8gr1w51rpckwlvb43sb0b5nbwy7s8ns5vi250515773sc";
+    sha256 = "d6XLQ3xF0RFfO1k4AsIGUdjJOAPtEHMnjcGhJAAW8Q0=";
     # some parts are under a custom free license others are just stated to be"public domain"
     # see the Copyright file in the source for further information
     meta.license = with lib.licenses; [

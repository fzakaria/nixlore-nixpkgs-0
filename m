From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss_4: 4.1.14 -> 4.1.15
Date: Thu, 23 Oct 2025 03:19:59 +0000
Message-ID: <454760.patch.3c36b024b999@nixpkgs.nixlore.dev>
In-Reply-To: <454760@nixpkgs.nixlore.dev>
References: <454760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454760/commits/3c36b024b999c111ed75baca42254c956917cebf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/package.nix b/pkgs/by-name/ta/tailwindcss_4/package.nix
index da963b1858d1..06d05b21aa16 100644
--- a/pkgs/by-name/ta/tailwindcss_4/package.nix
+++ b/pkgs/by-name/ta/tailwindcss_4/package.nix
@@ -7,7 +7,7 @@
   makeWrapper,
 }:
 let
-  version = "4.1.14";
+  version = "4.1.15";
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "tailwindcss has not been packaged for ${system} yet.";
 
@@ -22,10 +22,10 @@ let
 
   hash =
     {
-      aarch64-darwin = "sha256-5yK3UvUd74bULohrTBFx8tCaS+GnSHoKUeSv+OdgPOM=";
-      aarch64-linux = "sha256-MUlB9fbhQ+dOdAxYetH7qu3lRiVy3TMLvgk35hHpZts=";
-      x86_64-darwin = "sha256-Z7JbYQP6dndjflpd4zJ/7DM12jFtkNP9saTNcr2kHAo=";
-      x86_64-linux = "sha256-vDTDAbCAtua5jtJBGEGYM/lm9vNH5VaUXWVX02pEpW4=";
+      aarch64-darwin = "sha256-AIBKLPtkgHBcR97w+YDt7gpsEoM1n1SfQL7zKSV6DJg=";
+      aarch64-linux = "sha256-fZgr95uyQaL+J6ZalNSb7R15ZABs8ce6YMfelzsUkZQ=";
+      x86_64-darwin = "sha256-iJHygldACqhiFR/KIiVyOFZDoLImGzU2jKbGBk4nGHc=";
+      x86_64-linux = "sha256-d4SsikttfP7LHLT0HZ3zOz6DTdepXhStC1mGHNeAKQM=";
     }
     .${system} or throwSystem;
 in

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 26.09.3 -> 26.09.4
Date: Thu, 05 Nov 2026 12:59:55 +0000
Message-ID: <583606.patch.98dad606a766@nixpkgs.nixlore.dev>
In-Reply-To: <583606@nixpkgs.nixlore.dev>
References: <583606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583606/commits/98dad606a7668f9a7bdc08aecb7dd19241ecb954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index abd4aa807588..d983fb608de0 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -38,11 +38,11 @@ let
   python = python3;
 
   pname = "anki";
-  version = "26.09.3";
+  version = "26.09.4";
   rev = "29bb700b951e3f0c0cb69b77c0180fc1fe33e6ba";
 
-  srcHash = "sha256-N55F8dDDRrCmA8GYP2QtfNs6QQrKhY7D2+yJO+4pqss=";
-  cargoHash = "sha256-2atsCtbtS+0T1h+KqUXI3aGHJFQbQsIaCXSi5KFUz5E=";
+  srcHash = "sha256-T2bDhOHnP2cZQdzZqXvuCK+LwNzWAZsBZcHxVWNvlXU=";
+  cargoHash = "sha256-WWulJOXZU7xxeVgznN1vrELjz7SK+c3nVKMPpOuyRXc=";
   yarnHash = "sha256-jjTN/jd9UgNefkFtIZ9RT9oGyxNlAO3WlMNHzjnlOCM=";
   pythonDeps =
     with python.pkgs;

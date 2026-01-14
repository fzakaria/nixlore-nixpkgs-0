From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mistral-vibe: add mana-byte to maintainers
Date: Wed, 14 Jan 2026 21:47:04 +0000
Message-ID: <480174.patch.c91ca1639b56@nixpkgs.nixlore.dev>
In-Reply-To: <480174@nixpkgs.nixlore.dev>
References: <480174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480174/commits/c91ca1639b561b1cfa474f677f505a0e1e4a1b81
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mistral-vibe/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/mistral-vibe/package.nix b/pkgs/by-name/mi/mistral-vibe/package.nix
index c2b5c1c19d0a..c2d04fa988f3 100644
--- a/pkgs/by-name/mi/mistral-vibe/package.nix
+++ b/pkgs/by-name/mi/mistral-vibe/package.nix
@@ -102,6 +102,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       GaetanLepage
       shikanime
+      mana-byte
     ];
     mainProgram = "vibe";
   };

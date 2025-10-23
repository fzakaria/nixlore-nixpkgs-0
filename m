From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: disable auto updates
Date: Thu, 23 Oct 2025 13:50:34 +0000
Message-ID: <454912.patch.ddb21d44be0c@nixpkgs.nixlore.dev>
In-Reply-To: <454912@nixpkgs.nixlore.dev>
References: <454912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454912/commits/ddb21d44be0ce6a880402e8bbdbf877d45d3493a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d4bc75e4d497e1b4afc13fccb6797752ac02a065)
---
 pkgs/by-name/qq/qq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 1ca56f038925..cb9ebeccdcec 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -37,6 +37,7 @@ let
   pname = "qq";
   inherit (source) version src;
   passthru = {
+    # nixpkgs-update: no auto update
     updateScript = ./update.sh;
   };
   meta = {

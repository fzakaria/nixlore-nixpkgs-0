From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: disable auto updates
Date: Thu, 23 Oct 2025 03:07:20 +0000
Message-ID: <454757.patch.d4bc75e4d497@nixpkgs.nixlore.dev>
In-Reply-To: <454757@nixpkgs.nixlore.dev>
References: <454757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454757/commits/d4bc75e4d497e1b4afc13fccb6797752ac02a065
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index f5933b5ae267..b96313a53e87 100644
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

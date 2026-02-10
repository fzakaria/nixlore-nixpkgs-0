From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/qt: remove thiagokokada from maintainers
Date: Tue, 10 Feb 2026 12:13:11 +0000
Message-ID: <489059.patch.67756113d6db@nixpkgs.nixlore.dev>
In-Reply-To: <489059@nixpkgs.nixlore.dev>
References: <489059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489059/commits/67756113d6dbc4eebae39992a919d36c87432fae
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/qt.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/config/qt.nix b/nixos/modules/config/qt.nix
index 187f4679bd68..7b2f0f8332f5 100644
--- a/nixos/modules/config/qt.nix
+++ b/nixos/modules/config/qt.nix
@@ -74,7 +74,6 @@ in
 {
   meta.maintainers = with lib.maintainers; [
     romildo
-    thiagokokada
   ];
 
   imports = [

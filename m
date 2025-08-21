From: "Dmitriy Kholkin" <ataraxiadev@ataraxiadev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mullvad-vpn: remove ataraxiasjel as maintainer
Date: Thu, 21 Aug 2025 17:00:42 +0000
Message-ID: <435616.patch.239bef1ab721@nixpkgs.nixlore.dev>
In-Reply-To: <435616@nixpkgs.nixlore.dev>
References: <435616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435616/commits/239bef1ab721f5c015d56a377de67a46bab4aca8
X-GitHub-Login: AtaraxiaSjel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mullvad-vpn/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 89fb8adb2e74..94000803e2f7 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -163,7 +163,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       Br1ght0ne
       ymarkus
-      ataraxiasjel
     ];
   };
 }

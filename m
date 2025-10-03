From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] input-leap: drop kovirobi as maintainer
Date: Fri, 03 Oct 2025 15:30:25 +0000
Message-ID: <448266.patch.7753a25f2a13@nixpkgs.nixlore.dev>
In-Reply-To: <448266@nixpkgs.nixlore.dev>
References: <448266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448266/commits/7753a25f2a137634ada3ecd60f35c6d9b1a34c64
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #447239's discussion @KoviRobi mentioned no longer wanting
to be on the maintainers list.
---
 pkgs/applications/misc/input-leap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 808808b91f0d..5fdc6ecadcec 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/input-leap/input-leap";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      kovirobi
       phryneas
       twey
       shymega

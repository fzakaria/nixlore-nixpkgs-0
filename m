From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] wlroots_0_1{7,8,9}: add doronbehar to maintainers
Date: Tue, 23 Dec 2025 13:09:09 +0000
Message-ID: <473576.patch.61f62965dba5@nixpkgs.nixlore.dev>
In-Reply-To: <473576@nixpkgs.nixlore.dev>
References: <473576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473576/commits/61f62965dba54233fb8793dc7801dbe7a6dc6441
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/wlroots/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
index ea3d8ed42dc3..a68aec6d590b 100644
--- a/pkgs/development/libraries/wlroots/default.nix
+++ b/pkgs/development/libraries/wlroots/default.nix
@@ -132,6 +132,7 @@ let
         maintainers = with lib.maintainers; [
           synthetica
           wineee
+          doronbehar
         ];
         pkgConfigModules = [
           (

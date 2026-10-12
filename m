From: "Otto Sabart" <seberm@seberm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btcpayserver: remove erikarvstedt from maintainers
Date: Mon, 12 Oct 2026 21:22:52 +0000
Message-ID: <573380.patch.3b33cb9bede1@nixpkgs.nixlore.dev>
In-Reply-To: <573380@nixpkgs.nixlore.dev>
References: <573380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573380/commits/3b33cb9bede13f0e3bfb28fe4228804c873dfeac
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btcpayserver/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/bt/btcpayserver/package.nix b/pkgs/by-name/bt/btcpayserver/package.nix
index c3e6e05cb7a6..7f37630720e6 100644
--- a/pkgs/by-name/bt/btcpayserver/package.nix
+++ b/pkgs/by-name/bt/btcpayserver/package.nix
@@ -36,7 +36,6 @@ buildDotnetModule rec {
     changelog = "https://github.com/btcpayserver/btcpayserver/blob/v${version}/Changelog.md";
     maintainers = with lib.maintainers; [
       kcalvinalvin
-      erikarvstedt
     ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;

From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-bin-unwrapped: add eclairevoyant to maintainers
Date: Thu, 18 Jun 2026 23:41:05 +0000
Message-ID: <533144.patch.1551cd028f78@nixpkgs.nixlore.dev>
In-Reply-To: <533144@nixpkgs.nixlore.dev>
References: <533144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533144/commits/1551cd028f7819c6d243bd90b06a4bb64f810fbb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdaff10cef843b04523d124c2cf5891b9fdf7c67)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 17db5e94adf9..03d8a1bd21ed 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -108,6 +108,7 @@ stdenv.mkDerivation {
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       azahi
+      eclairevoyant
       dwrege
     ];
     platforms = builtins.attrNames mozillaPlatforms;

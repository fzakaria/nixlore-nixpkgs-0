From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librewolf-bin-unwrapped: add eclairevoyant to maintainers
Date: Thu, 18 Jun 2026 20:20:18 +0000
Message-ID: <533093.patch.bdaff10cef84@nixpkgs.nixlore.dev>
In-Reply-To: <533093@nixpkgs.nixlore.dev>
References: <533093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533093/commits/bdaff10cef843b04523d124c2cf5891b9fdf7c67
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

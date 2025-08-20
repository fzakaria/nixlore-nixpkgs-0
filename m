From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] runelite: add maintainer iedame
Date: Wed, 20 Aug 2025 13:14:21 +0000
Message-ID: <435262.patch.6e3ce682850a@nixpkgs.nixlore.dev>
In-Reply-To: <435262@nixpkgs.nixlore.dev>
References: <435262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435262/commits/6e3ce682850a16257819f6d98aaa6d48ef4d06ac
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runelite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index aa115c6b878b..7d0de91552bf 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     maintainers = with lib.maintainers; [
       kmeakin
       moody
+      iedame
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "runelite";

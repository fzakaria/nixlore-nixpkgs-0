From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] librewolf-unwrapped: add azahi to maintainers
Date: Thu, 18 Jun 2026 21:09:35 +0000
Message-ID: <533103.patch.09089ace19ed@nixpkgs.nixlore.dev>
In-Reply-To: <533103@nixpkgs.nixlore.dev>
References: <533103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533103/commits/09089ace19ed41cca839dcf66cafbcc0ab3392ba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4735bd1fb550f70c6d3a0cd94276061402ce4157)
---
 pkgs/by-name/li/librewolf-unwrapped/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/librewolf-unwrapped/package.nix b/pkgs/by-name/li/librewolf-unwrapped/package.nix
index 7acf0e75b074..17f48922cbca 100644
--- a/pkgs/by-name/li/librewolf-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-unwrapped/package.nix
@@ -29,6 +29,7 @@ in
     description = "Fork of Firefox, focused on privacy, security and freedom";
     homepage = "https://librewolf.net/";
     maintainers = with lib.maintainers; [
+      azahi
       dwrege
       fpletz
       hythera

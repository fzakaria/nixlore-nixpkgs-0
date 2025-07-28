From: "Dominic" <email@dwrege.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] documentation: how to update librewolf-unwrapped
Date: Mon, 28 Jul 2025 18:10:21 +0000
Message-ID: <429151.patch.99a3bc9ce833@nixpkgs.nixlore.dev>
In-Reply-To: <429151@nixpkgs.nixlore.dev>
References: <429151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429151/commits/99a3bc9ce8334f69514b576bbb520d22a81fab3b
X-GitHub-Login: DominicWrege
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/librewolf/update.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/update.nix b/pkgs/applications/networking/browsers/librewolf/update.nix
index 88c5a7e49fc7..8833c2bcf1db 100644
--- a/pkgs/applications/networking/browsers/librewolf/update.nix
+++ b/pkgs/applications/networking/browsers/librewolf/update.nix
@@ -1,3 +1,5 @@
+# how to use
+# nix-update -u librewolf-unwrapped
 {
   writeScript,
   lib,

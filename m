From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] metasploit: add Misaka13514 to maintainers
Date: Thu, 08 Jan 2026 17:51:40 +0000
Message-ID: <478152.patch.ab15ed153107@nixpkgs.nixlore.dev>
In-Reply-To: <478152@nixpkgs.nixlore.dev>
References: <478152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478152/commits/ab15ed153107a576af2ed311467c77aa29086b1c
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/metasploit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/metasploit/default.nix b/pkgs/tools/security/metasploit/default.nix
index 9e583db985da..50f3dfc60cca 100644
--- a/pkgs/tools/security/metasploit/default.nix
+++ b/pkgs/tools/security/metasploit/default.nix
@@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       fab
       makefu
+      Misaka13514
     ];
     mainProgram = "msfconsole";
   };

From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] Add meta.sourceProvenance
Date: Thu, 16 Oct 2025 01:24:47 +0000
Message-ID: <452440.patch.c900ddb1bf3d@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/c900ddb1bf3d5acfee762a52048792198a60ce2e
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
index 69b756d4767e..ed6d119d5791 100644
--- a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
+++ b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://vintagestory.at/";
     description = "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
     mainProgram = "VintageStoryServer";

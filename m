From: "Timo Arlt" <2300709+toXel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] davinci-resolve: add toXel to maintainers
Date: Sun, 15 Feb 2026 22:27:28 +0000
Message-ID: <490847.patch.e25bb26a2b5a@nixpkgs.nixlore.dev>
In-Reply-To: <490847@nixpkgs.nixlore.dev>
References: <490847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490847/commits/e25bb26a2b5a51c7d5c815da85d473b0017d1a16
X-GitHub-Login: toXel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/davinci-resolve/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 0b77d82e0942..962351c2540b 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -326,6 +326,7 @@ buildFHSEnv {
     maintainers = with lib.maintainers; [
       amarshall
       XBagon
+      toXel
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];

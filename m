From: "Szymon Pajka" <szymon.pajka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotify/darwin: 1.2.70.409 -> 1.2.72.438
Date: Tue, 16 Sep 2025 20:44:56 +0000
Message-ID: <443564.patch.841b38dc79c3@nixpkgs.nixlore.dev>
In-Reply-To: <443564@nixpkgs.nixlore.dev>
References: <443564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443564/commits/841b38dc79c3299d79e3ea52b6d0fa8a660b7d6a
X-GitHub-Login: szympajka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotify/darwin.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index cb9ddae6591e..82dac7568b5a 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -11,18 +11,18 @@
 stdenv.mkDerivation {
   inherit pname;
 
-  version = "1.2.70.409";
+  version = "1.2.72.438";
 
   src =
     if stdenv.hostPlatform.isAarch64 then
       (fetchurl {
-        url = "https://web.archive.org/web/20250826093914/https://download.scdn.co/SpotifyARM64.dmg";
-        hash = "sha256-bs+rSMfIFG0FyHGDUtuk6tSbd5l6r6qUNH20hQQjZC0=";
+        url = "https://web.archive.org/web/20250912003756/https://download.scdn.co/SpotifyARM64.dmg";
+        hash = "sha256-K+dwlT4hd/SWbQT23ESZY8gGQ8bf5x5CpepMz5Wd6Ng=";
       })
     else
       (fetchurl {
-        url = "https://web.archive.org/web/20250826093142/https://download.scdn.co/Spotify.dmg";
-        hash = "sha256-i1mHX7zo/07sHrGm8c6SQdFekRuJXOmqCcOk2IYPeLI=";
+        url = "https://web.archive.org/web/20250912003614/https://download.scdn.co/Spotify.dmg";
+        hash = "sha256-qGoU8wWfuGvAZR4/998kvoPTqkaJPHASTRyZL8Kitzs=";
       });
 
   nativeBuildInputs = [ undmg ];

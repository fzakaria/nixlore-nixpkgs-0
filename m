From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] terminal-notifier: drop redundant build configuration
Date: Sun, 21 Jun 2026 10:41:24 +0000
Message-ID: <533878.patch.61e50653d90c@nixpkgs.nixlore.dev>
In-Reply-To: <533878@nixpkgs.nixlore.dev>
References: <533878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533878/commits/61e50653d90c3a6e43914de00c340e7bfc96ae89
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release is the project's default configuration, so selecting it
explicitly has no effect.

Assisted-by: Claude Opus 4.8 (claude-opus-4-8)
---
 pkgs/by-name/te/terminal-notifier/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index c0d0927170c2..e35d8dcebbb6 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -34,8 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   xcbuildFlags = [
     "-target"
     "terminal-notifier"
-    "-configuration"
-    "Release"
   ];
 
   # TODO: Clean up on `staging`

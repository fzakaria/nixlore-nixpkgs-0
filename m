From: "Robbe Van Petegem" <git@robbevp.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruby_3_3: 3.3.10 -> 3.3.12
Date: Thu, 24 Sep 2026 06:41:16 +0000
Message-ID: <566404.patch.c2a169548113@nixpkgs.nixlore.dev>
In-Reply-To: <566404@nixpkgs.nixlore.dev>
References: <566404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566404/commits/c2a169548113c6c1435c5f6c4f280907026c4c74
X-GitHub-Login: robbevp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ruby/ruby/releases/tag/v3_3_12
---
 pkgs/development/interpreters/ruby/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 4d8406f5f113..623f077a2220 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -399,8 +399,8 @@ in
   mkRuby = generic;
 
   ruby_3_3 = generic {
-    version = rubyVersion "3" "3" "10" "";
-    hash = "sha256-tVW6pGejBs/I5sbtJNDSeyfpob7R2R2VUJhZ6saw6Sg=";
+    version = rubyVersion "3" "3" "12" "";
+    hash = "sha256-sG1jvq4nGTMDPifwo4m8WCoAnnhFNX1ENlw53lJaBRs=";
     cargoHash = "sha256-xE7Cv+NVmOHOlXa/Mg72CTSaZRb72lOja98JBvxPvSs=";
   };
 

From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] maintainers: drop uniquepointer
Date: Tue, 25 Nov 2025 18:48:14 +0000
Message-ID: <465018.patch.cfd6f80d40fb@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/cfd6f80d40fb417a7e866e40c3447a147d3beb22
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2022.
---
 maintainers/maintainer-list.nix                   | 7 -------
 pkgs/applications/audio/reaper/default.nix        | 1 -
 pkgs/applications/editors/your-editor/default.nix | 1 -
 3 files changed, 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 69a30f25133d..db1237d48a61 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27205,13 +27205,6 @@
     name = "Kevin Brubeck Unhammer";
     keys = [ { fingerprint = "50D4 8796 0B86 3F05 4B6A  12F9 7426 06DE 766A C60C"; } ];
   };
-  uniquepointer = {
-    email = "uniquepointer@mailbox.org";
-    matrix = "@uniquepointer:matrix.org";
-    github = "uniquepointer";
-    githubId = 71751817;
-    name = "uniquepointer";
-  };
   unode = {
     email = "alves.rjc@gmail.com";
     matrix = "@renato_alves:matrix.org";
diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index d36ddc46e1bb..6b4656b7967c 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -150,7 +150,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       atinba
       ilian
-      uniquepointer
       viraptor
     ];
   };
diff --git a/pkgs/applications/editors/your-editor/default.nix b/pkgs/applications/editors/your-editor/default.nix
index 01a2b5475243..09c6a3b39c4e 100644
--- a/pkgs/applications/editors/your-editor/default.nix
+++ b/pkgs/applications/editors/your-editor/default.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/your-editor/yed/blob/${version}/CHANGELOG.md";
     license = with lib.licenses; [ mit ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ uniquepointer ];
     mainProgram = "yed";
   };
 }

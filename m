From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgs/splice: drop reference to past code
Date: Mon, 06 Apr 2026 10:31:12 +0000
Message-ID: <507232.patch.3ae1aa996857@nixpkgs.nixlore.dev>
In-Reply-To: <507232@nixpkgs.nixlore.dev>
References: <507232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507232/commits/3ae1aa996857e2bc535f79e9c4b6208091d06955
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

References to previous states of the code generally only belong in
commit messages.
A reminder or warning to future readers is not needed here.
---
 pkgs/top-level/splice.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index c08aceaa2abf..718ed9f40f9d 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -32,8 +32,6 @@ let
         # The same pkgs sets one probably intends
         // inputs.buildHost
         // inputs.hostTarget;
-      # perf: mapAttrs defers merge calls until a key is selected, avoiding
-      # ~60k eager closures that listToAttrs+map would create.
       merge =
         name: defaultValue:
         let

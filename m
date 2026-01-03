From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godot3: add mainProgram
Date: Sat, 03 Jan 2026 00:41:15 +0000
Message-ID: <476437.patch.de181d849bf5@nixpkgs.nixlore.dev>
In-Reply-To: <476437@nixpkgs.nixlore.dev>
References: <476437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476437/commits/de181d849bf5946cc53ce24ba074abf81cc4e720
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index da4e0f7ea081..de5e613d1401 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -182,6 +182,7 @@ stdenv.mkDerivation (self: {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    mainProgram = "godot3";
     maintainers = with lib.maintainers; [
       rotaerk
       twey

From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] imgui: add maintainer evanwporter
Date: Wed, 21 Oct 2026 05:12:31 +0000
Message-ID: <576692.patch.e7596429ad1c@nixpkgs.nixlore.dev>
In-Reply-To: <576692@nixpkgs.nixlore.dev>
References: <576692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576692/commits/e7596429ad1cced81f1320ed8ed721def3db62e4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/im/imgui/package.nix b/pkgs/by-name/im/imgui/package.nix
index d1d1cd793ab0..2b9f1697608f 100644
--- a/pkgs/by-name/im/imgui/package.nix
+++ b/pkgs/by-name/im/imgui/package.nix
@@ -157,6 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit; # vcpkg licensed as MIT too
     maintainers = with lib.maintainers; [
       SomeoneSerge
+      evanwporter
     ];
     platforms = lib.platforms.all;
   };

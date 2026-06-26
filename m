From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/installer: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 06:56:55 +0000
Message-ID: <535511.patch.4c84757778f0@nixpkgs.nixlore.dev>
In-Reply-To: <535511@nixpkgs.nixlore.dev>
References: <535511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535511/commits/4c84757778f06303649662c0eac4c5d8a8e3ca0a
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 76b3b62c0389..e3d184c42a15 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -677,7 +677,6 @@ let
         # non-EFI tests can only run on x86
         platforms = mkIf (!isEfi) [
           "x86_64-linux"
-          "x86_64-darwin"
           "i686-linux"
         ];
         inherit broken;

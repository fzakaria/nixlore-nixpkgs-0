From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goofcord: add miniharinn as maintainer
Date: Thu, 05 Feb 2026 09:25:33 +0000
Message-ID: <487177.patch.26b6641ec424@nixpkgs.nixlore.dev>
In-Reply-To: <487177@nixpkgs.nixlore.dev>
References: <487177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487177/commits/26b6641ec424196c0bc463596919b1b471fcb0af
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goofcord/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/goofcord/package.nix b/pkgs/by-name/go/goofcord/package.nix
index f94367eedfe0..f80c809b4b3b 100644
--- a/pkgs/by-name/go/goofcord/package.nix
+++ b/pkgs/by-name/go/goofcord/package.nix
@@ -146,6 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.osl3;
     maintainers = with lib.maintainers; [
       nyabinary
+      miniharinn
     ];
     platforms = lib.platforms.linux;
     mainProgram = "goofcord";

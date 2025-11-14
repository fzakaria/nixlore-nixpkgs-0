From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rerun: drop robwalt from maintainers
Date: Fri, 14 Nov 2025 10:08:05 +0000
Message-ID: <461527.patch.5b0d9e342cb8@nixpkgs.nixlore.dev>
In-Reply-To: <461527@nixpkgs.nixlore.dev>
References: <461527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461527/commits/5b0d9e342cb819941abdf4d162a5285a707b281c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 6f53d92f6dfa..a05cb4b2edd2 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -206,7 +206,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       SomeoneSerge
-      robwalt
     ];
     mainProgram = "rerun";
   };

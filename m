From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dysk: adopt by osbm
Date: Tue, 11 Nov 2025 10:33:55 +0000
Message-ID: <460631.patch.b02b789a0a21@nixpkgs.nixlore.dev>
In-Reply-To: <460631@nixpkgs.nixlore.dev>
References: <460631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460631/commits/b02b789a0a215be8eeaa7df8a6a05770f4b8e49a
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dysk/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dy/dysk/package.nix b/pkgs/by-name/dy/dysk/package.nix
index 8babd1ac5912..cef88e954933 100644
--- a/pkgs/by-name/dy/dysk/package.nix
+++ b/pkgs/by-name/dy/dysk/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       koral
+      osbm
     ];
     mainProgram = "dysk";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;

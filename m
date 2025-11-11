From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qdl: adopt
Date: Tue, 11 Nov 2025 07:07:23 +0000
Message-ID: <460586.patch.8580a0b9c284@nixpkgs.nixlore.dev>
In-Reply-To: <460586@nixpkgs.nixlore.dev>
References: <460586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460586/commits/8580a0b9c284d975be780217787fba186c840034
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qd/qdl/package.nix b/pkgs/by-name/qd/qdl/package.nix
index 3788ff382b49..ba99aa7cc4f3 100644
--- a/pkgs/by-name/qd/qdl/package.nix
+++ b/pkgs/by-name/qd/qdl/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       muscaln
       anas
+      numinit
     ];
     platforms = lib.platforms.linux;
     mainProgram = "qdl";

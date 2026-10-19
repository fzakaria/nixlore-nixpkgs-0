From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] taskwarrior{2,3}: add me-and as maintainer
Date: Mon, 19 Oct 2026 12:10:35 +0000
Message-ID: <575978.patch.909f91444095@nixpkgs.nixlore.dev>
In-Reply-To: <575978@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978/commits/909f914440959dc8d6147391142dbf2821657664
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior2/package.nix | 1 +
 pkgs/by-name/ta/taskwarrior3/package.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ta/taskwarrior2/package.nix b/pkgs/by-name/ta/taskwarrior2/package.nix
index 53e4ce97e3a4..4c6e21aa2869 100644
--- a/pkgs/by-name/ta/taskwarrior2/package.nix
+++ b/pkgs/by-name/ta/taskwarrior2/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       oxalica
       Necior
+      me-and
     ];
     mainProgram = "task";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 1e738ab904a9..1349172cdbbd 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -130,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
       mlaradji
       doronbehar
       Necior
+      me-and
     ];
     mainProgram = "task";
     platforms = lib.platforms.unix;

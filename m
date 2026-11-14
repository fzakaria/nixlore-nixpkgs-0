From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] vala{,_0_56}: add cpe information
Date: Sat, 14 Nov 2026 00:10:59 +0000
Message-ID: <587903.patch.bb4e72389d93@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/bb4e72389d933c159f7fd7be479d3b8aef9dea18
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 65c4d3a1af0a..da41f834d726 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -114,6 +114,7 @@ let
         description = "Compiler for GObject type system";
         homepage = "https://vala.dev";
         license = lib.licenses.lgpl21Plus;
+        identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" version;
         platforms = lib.platforms.unix;
         maintainers = with lib.maintainers; [
           antono

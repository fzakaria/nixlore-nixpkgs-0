From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] openmw: add iedame to maintainers
Date: Tue, 01 Dec 2026 19:14:41 +0000
Message-ID: <596225.patch.3c4da3e3b9f9@nixpkgs.nixlore.dev>
In-Reply-To: <596225@nixpkgs.nixlore.dev>
References: <596225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596225/commits/3c4da3e3b9f9927a48ae0b9607f1433ae525bb78
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openmw/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
index b29314e6c95d..0924dc2c84d3 100644
--- a/pkgs/by-name/op/openmw/package.nix
+++ b/pkgs/by-name/op/openmw/package.nix
@@ -176,6 +176,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       marius851000
       sigmasquadron
+      iedame
     ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
     # Nixpkgs' NT infrastructure is currently incapable of building this.

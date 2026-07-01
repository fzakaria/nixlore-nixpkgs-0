From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lens: add qweered as maintainer
Date: Wed, 01 Jul 2026 19:46:04 +0000
Message-ID: <537554.patch.95efce09c351@nixpkgs.nixlore.dev>
In-Reply-To: <537554@nixpkgs.nixlore.dev>
References: <537554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537554/commits/95efce09c3512e6cb4c579cd515d3acac793fa82
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/le/lens/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index 0decf480c2ad..dd955dbe67de 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -35,6 +35,7 @@ let
     license = lib.licenses.lens;
     maintainers = with lib.maintainers; [
       dbirks
+      qweered
       RossComputerGuy
       starkca90
     ];

From: "Ben Potter" <me@bpmct.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coder: add bpmct, developmentcats, phorcys420 to maintainers
Date: Fri, 26 Jun 2026 16:03:27 +0000
Message-ID: <535719.patch.b8b221d8eb96@nixpkgs.nixlore.dev>
In-Reply-To: <535719@nixpkgs.nixlore.dev>
References: <535719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535719/commits/b8b221d8eb960377b4db73851ff800d742c6ae67
X-GitHub-Login: bpmct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Coder Agent (Anthropic Claude)
---
 pkgs/by-name/co/coder/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/coder/package.nix b/pkgs/by-name/co/coder/package.nix
index f27e0b8ada55..154731d278c8 100644
--- a/pkgs/by-name/co/coder/package.nix
+++ b/pkgs/by-name/co/coder/package.nix
@@ -102,8 +102,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.agpl3Only;
     mainProgram = "coder";
     maintainers = with lib.maintainers; [
+      bpmct
+      developmentcats
       ghuntley
       kylecarbs
+      phorcys420
     ];
   };
 

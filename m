From: "Stas Lyakhov" <nix@lyakhovs.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chipsec: add staslyakhov as maintainer
Date: Sun, 18 Jan 2026 19:04:15 +0000
Message-ID: <481389.patch.e120e207698b@nixpkgs.nixlore.dev>
In-Reply-To: <481389@nixpkgs.nixlore.dev>
References: <481389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481389/commits/e120e207698bb6c71c9ee75d82b99e5abdeb90c9
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/chipsec/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
index e9693fd06ac5..d5e53541d06f 100644
--- a/pkgs/tools/security/chipsec/default.nix
+++ b/pkgs/tools/security/chipsec/default.nix
@@ -81,6 +81,7 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [
       johnazoidberg
       erdnaxe
+      staslyakhov
     ];
     platforms = if withDriver then [ "x86_64-linux" ] else with lib.platforms; linux ++ darwin;
     # https://github.com/chipsec/chipsec/issues/1793

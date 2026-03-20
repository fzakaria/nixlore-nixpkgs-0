From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] babashka: add deejayem to maintainers
Date: Fri, 20 Mar 2026 17:32:45 +0000
Message-ID: <501684.patch.02ccfb80467b@nixpkgs.nixlore.dev>
In-Reply-To: <501684@nixpkgs.nixlore.dev>
References: <501684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501684/commits/02ccfb80467be408b7f8fa9025b0a24cb1dce17e
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/babashka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/babashka/default.nix b/pkgs/development/interpreters/babashka/default.nix
index 4941f88da746..0e517c67c139 100644
--- a/pkgs/development/interpreters/babashka/default.nix
+++ b/pkgs/development/interpreters/babashka/default.nix
@@ -106,6 +106,7 @@ buildGraalvmNativeImage (finalAttrs: {
     maintainers = with lib.maintainers; [
       bandresen
       bhougland
+      deejayem
       DerGuteMoritz
       jlesquembre
     ];

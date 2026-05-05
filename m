From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/93] bruno-cli: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:24 +0000
Message-ID: <516961.patch.aca447068e5f@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/aca447068e5f07d97147e6cf43d5c0cc13482f03
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/bruno-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/bruno-cli/package.nix b/pkgs/by-name/br/bruno-cli/package.nix
index 8f9c54f3e414..793aa0d5e668 100644
--- a/pkgs/by-name/br/bruno-cli/package.nix
+++ b/pkgs/by-name/br/bruno-cli/package.nix
@@ -104,7 +104,7 @@ buildNpmPackage {
   '';
 
   passthru.tests.help = testers.runCommand {
-    name = "${pname}-help-test";
+    name = "bruno-cli-help-test";
     nativeBuildInputs = [ bruno-cli ];
     script = ''
       bru --help && touch $out

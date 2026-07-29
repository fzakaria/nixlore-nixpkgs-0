From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] nixos-vars: improve phrasing a bit
Date: Wed, 29 Jul 2026 18:52:14 +0000
Message-ID: <547171.patch.fea0c563b81f@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/fea0c563b81f391c20095441af4c3658878bae3f
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will squash this eventually...
---
 nixos/modules/security/vars.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 55a40208a4f8..358e55a28d8b 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -298,7 +298,7 @@ in
 
     generators = lib.mkOption {
       description = ''
-        A set of generators that each are expected to produce a set of files
+        A set of generators that are each expected to produce a set of files
         under a directory. Generators can produce files using a script,
         possibly referencing values produced by other generators and user
         input.

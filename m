From: "Kayleb Barker" <88671402+Eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postorious: modernize
Date: Thu, 11 Jun 2026 14:25:11 +0000
Message-ID: <530749.patch.7a8118414e04@nixpkgs.nixlore.dev>
In-Reply-To: <530749@nixpkgs.nixlore.dev>
References: <530749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530749/commits/7a8118414e046da727c839fee84837f4386ebd45
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/mailman/postorius.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/mailman/postorius.nix b/pkgs/servers/mail/mailman/postorius.nix
index f25a2ac011a8..5e9dc023638a 100644
--- a/pkgs/servers/mail/mailman/postorius.nix
+++ b/pkgs/servers/mail/mailman/postorius.nix
@@ -11,7 +11,7 @@ with python3.pkgs;
 buildPythonPackage (finalAttrs: {
   pname = "postorius";
   version = "1.3.13";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;

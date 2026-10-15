From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib/customisation/makeOverridable: fix indentation
Date: Thu, 15 Oct 2026 04:38:14 +0000
Message-ID: <574245.patch.564103aa4a28@nixpkgs.nixlore.dev>
In-Reply-To: <574245@nixpkgs.nixlore.dev>
References: <574245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574245/commits/564103aa4a28e8903a260c846a35940681ad6cba
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 3b7f68580053..6667b36f4c51 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -166,7 +166,7 @@ rec {
           # Re-call the function but with different arguments
           overrideArgs = mirrorArgs (
             /**
-                    Change the arguments with which a certain function is called.
+              Change the arguments with which a certain function is called.
 
               In some cases, you may find a list of possible attributes to pass in this function's `__functionArgs` attribute, but it will not be complete for an original function like `args@{foo, ...}: ...`, which accepts arbitrary attributes.
 

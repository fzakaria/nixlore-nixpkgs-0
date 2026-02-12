From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.kanidm: fix option renames
Date: Thu, 12 Feb 2026 14:52:27 +0000
Message-ID: <489809.patch.9a5b42b5c1fc@nixpkgs.nixlore.dev>
In-Reply-To: <489809@nixpkgs.nixlore.dev>
References: <489809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489809/commits/9a5b42b5c1fc2f461708c46b4f7f749edcbadb76
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kanidm.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index 4ee6ce4cd1da..3594a25c8407 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -68,10 +68,10 @@ in
             verify_ca = true;
             verify_hostnames = true;
           };
-          unix = {
-            enable = true;
-            kanidm.pam_allowed_login_groups = [ "shell" ];
-          };
+        };
+        unix = {
+          enable = true;
+          settings.kanidm.pam_allowed_login_groups = [ "shell" ];
         };
       };
 

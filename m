From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_ssh_agent_auth: add license
Date: Fri, 11 Sep 2026 05:06:56 +0000
Message-ID: <562141.patch.599e2f971991@nixpkgs.nixlore.dev>
In-Reply-To: <562141@nixpkgs.nixlore.dev>
References: <562141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562141/commits/599e2f9719918e320fd351e357a8c3d26494fcc2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_ssh_agent_auth/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
index 45f7a5b5cfcc..9ba366cb7db5 100644
--- a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
+++ b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
@@ -101,5 +101,11 @@ stdenv.mkDerivation rec {
     description = "PAM module for authentication through the SSH agent";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    license =
+      with lib.licenses;
+      AND [
+        bsd2 # pam_ssh_agent_auth
+        publicDomain # ed25519-donna
+      ];
   };
 }

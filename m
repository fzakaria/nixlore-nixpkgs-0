From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 75/90] nixos/security/pam: `types.str` -> `types.path` for path options
Date: Sat, 11 Oct 2025 08:16:38 +0000
Message-ID: <450933.patch.156ea4edfbcd@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933/commits/156ea4edfbcd224009c515dac19b2a2b4b8e53a2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 61b39cb8e2cf..6390848dedfc 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1681,7 +1681,7 @@ in
     };
 
     security.pam.makeHomeDir.skelDirectory = lib.mkOption {
-      type = lib.types.str;
+      type = lib.types.path;
       default = "/var/empty";
       example = "/etc/skel";
       description = ''

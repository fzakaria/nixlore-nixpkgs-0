From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: allow and default to "log_media=syslog"
Date: Fri, 06 Nov 2026 00:03:25 +0000
Message-ID: <583825.patch.ac1653bdcb80@nixpkgs.nixlore.dev>
In-Reply-To: <583825@nixpkgs.nixlore.dev>
References: <583825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583825/commits/ac1653bdcb80e1a25d700baf42e1fd1549b921bb
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/crowdsec/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec/default.nix b/nixos/modules/services/security/crowdsec/default.nix
index 530db3f399ce..c2c5822430a3 100644
--- a/nixos/modules/services/security/crowdsec/default.nix
+++ b/nixos/modules/services/security/crowdsec/default.nix
@@ -179,8 +179,9 @@ in
                     type = lib.types.enum [
                       "stdout"
                       "file"
+                      "syslog"
                     ];
-                    default = "stdout";
+                    default = "syslog";
                     description = "Log media";
                   };
                 };

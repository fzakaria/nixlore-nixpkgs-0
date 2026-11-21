From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sudo: fix NOFOLLOW typo in the command options enum
Date: Sat, 21 Nov 2026 13:47:28 +0000
Message-ID: <591324.patch.adecc463bcab@nixpkgs.nixlore.dev>
In-Reply-To: <591324@nixpkgs.nixlore.dev>
References: <591324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591324/commits/adecc463bcab7a6d4f8eb602aaacc9dab2e50df7
X-GitHub-Login: ostermayer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/security/sudo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index 150dd963d106..f534bb129070 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -187,7 +187,7 @@ in
                             "MAIL"
                             "NOMAIL"
                             "FOLLOW"
-                            "NOFLLOW"
+                            "NOFOLLOW"
                             "INTERCEPT"
                             "NOINTERCEPT"
                           ]);

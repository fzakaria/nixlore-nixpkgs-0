From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prosody: add ldap authentication option
Date: Thu, 26 Feb 2026 10:06:28 +0000
Message-ID: <494314.patch.28d2f3ce12d1@nixpkgs.nixlore.dev>
In-Reply-To: <494314@nixpkgs.nixlore.dev>
References: <494314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494314/commits/28d2f3ce12d1352ae3d684d5959254986253cee6
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index b2f480920db5..8bf9770e62cf 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -886,6 +886,7 @@ in
           "internal_hashed"
           "cyrus"
           "anonymous"
+          "ldap"
         ];
         default = "internal_hashed";
         example = "internal_plain";

From: "Aleksei Zolotov" <freopen@freopen.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stalwart: Fix broken Stalwart documentation link in configuration
Date: Sat, 18 Jul 2026 10:55:43 +0000
Message-ID: <543194.patch.5342f797d6da@nixpkgs.nixlore.dev>
In-Reply-To: <543194@nixpkgs.nixlore.dev>
References: <543194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543194/commits/5342f797d6dad6e40284e1eb22383a1035d39aab
X-GitHub-Login: freopen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 4e596ad3e572..d4b3bf801042 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -57,7 +57,7 @@ in
       default = { };
       description = ''
         Configuration options for the Stalwart server.
-        See <https://stalw.art/docs/category/configuration> for available options.
+        See <https://stalw.art/docs/configuration> for available options.
 
         By default, the module is configured to store everything locally.
       '';

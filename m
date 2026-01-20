From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/stalwart: update setting description
Date: Tue, 20 Jan 2026 00:43:29 +0000
Message-ID: <481815.patch.7d08d5257bad@nixpkgs.nixlore.dev>
In-Reply-To: <481815@nixpkgs.nixlore.dev>
References: <481815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481815/commits/7d08d5257bad85e533759237177ce025ad4ce289
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* address review comment:
 https://github.com/NixOS/nixpkgs/pull/481815/files#r2706718725
---
 nixos/modules/services/mail/stalwart.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index 1bdc2db6b457..3d7c6be0de53 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -45,7 +45,7 @@ in
       inherit (configFormat) type;
       default = { };
       description = ''
-        Configuration options for the Stalwart collaboration and e-mail server.
+        Configuration options for the Stalwart server.
         See <https://stalw.art/docs/category/configuration> for available options.
 
         By default, the module is configured to store everything locally.

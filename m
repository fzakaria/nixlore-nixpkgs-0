From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nzbget: fix github repository link
Date: Sat, 16 Aug 2025 08:31:37 +0000
Message-ID: <434174.patch.e77bbd9e80e5@nixpkgs.nixlore.dev>
In-Reply-To: <434174@nixpkgs.nixlore.dev>
References: <434174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434174/commits/e77bbd9e80e557e5334b55246dc8f6d960144ec5
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's long been living at nzbgetcom/nzbget, not nzbget/nzbget.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 nixos/modules/services/misc/nzbget.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
index 3891486311f1..6ca1d88e51de 100644
--- a/nixos/modules/services/misc/nzbget.nix
+++ b/nixos/modules/services/misc/nzbget.nix
@@ -72,7 +72,7 @@ in
         default = { };
         description = ''
           NZBGet configuration, passed via command line using switch -o. Refer to
-          <https://github.com/nzbget/nzbget/blob/master/nzbget.conf>
+          <https://github.com/nzbgetcom/nzbget/blob/develop/nzbget.conf>
           for details on supported values.
         '';
         example = {

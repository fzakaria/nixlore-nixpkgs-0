From: "Daniel Langbein" <daniel@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/homer: fix escape docstring
Date: Thu, 31 Jul 2025 17:57:07 +0000
Message-ID: <429908.patch.09206bfe3349@nixpkgs.nixlore.dev>
In-Reply-To: <429908@nixpkgs.nixlore.dev>
References: <429908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429908/commits/09206bfe334955f3e9d87acde9425adbab82edd4
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/homer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/homer.nix b/nixos/modules/services/web-apps/homer.nix
index 28936bf57be0..50c460c4a6c1 100644
--- a/nixos/modules/services/web-apps/homer.nix
+++ b/nixos/modules/services/web-apps/homer.nix
@@ -49,7 +49,7 @@ in
 
         To add files such as icons or backgrounds, you can reference them in line such as
         ```nix
-        icon = "$\{./icon.png}";
+        icon = "''${./icon.png}";
         ```
         This will add the file to the nix store upon build, referencing it by file path as expected by Homer.
       '';

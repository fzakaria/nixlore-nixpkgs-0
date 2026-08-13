From: "git@71rd.net" <git@71rd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/godns: fix link formatting in documentation
Date: Thu, 13 Aug 2026 21:30:29 +0000
Message-ID: <552432.patch.84b5c29a8b75@nixpkgs.nixlore.dev>
In-Reply-To: <552432@nixpkgs.nixlore.dev>
References: <552432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552432/commits/84b5c29a8b7525b60d6325aaf8a451e7bb30b9a9
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linking to a source with ```
[section](1)

[1] http://example.com/config
```
conflicts with formatting the descriptions using markdown
---
 nixos/modules/services/networking/godns.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/godns.nix b/nixos/modules/services/networking/godns.nix
index e69460ba14c8..5e0484f638b3 100644
--- a/nixos/modules/services/networking/godns.nix
+++ b/nixos/modules/services/networking/godns.nix
@@ -29,10 +29,8 @@ in
       };
 
       description = ''
-        Configuration for GoDNS. Refer to the [configuration section](1) in the
+        Configuration for GoDNS. Refer to the [configuration section](https://github.com/TimothyYe/godns?tab=readme-ov-file#configuration) in the
         GoDNS GitHub repository for details.
-
-        [1]: https://github.com/TimothyYe/godns?tab=readme-ov-file#configuration
       '';
 
       example = {

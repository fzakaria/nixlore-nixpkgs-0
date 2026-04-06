From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud33Packages.apps.memories: init at 8.0.1
Date: Mon, 06 Apr 2026 17:33:27 +0000
Message-ID: <507327.rc3040731119@nixpkgs.nixlore.dev>
In-Reply-To: <507327.rc3040729777@nixpkgs.nixlore.dev>
References: <507327@nixpkgs.nixlore.dev> <507327.rc3040729777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507327#discussion_r3040731119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/memories.nix b/pkgs/servers/nextcloud/packages/apps/memories.nix
> @@ -13,11 +13,12 @@
>  let
>    latestVersionForNc = {
>      "31" = {
> -      version = "7.8.2";
> -      appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
> -      srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
> +      version = "8.0.1";

```diff
--- a/pkgs/servers/nextcloud/packages/apps/memories.nix
+++ b/pkgs/servers/nextcloud/packages/apps/memories.nix
@@ -12,12 +12,16 @@
 }:
 let
   latestVersionForNc = {
-    "31" = {
+    "32" = {
       version = "7.8.2";
       appHash = "sha256-O59G5kUkYlYxr8p/vEqs3LqLRKJZbeEgDhdY5eHfnZg=";
       srcHash = "sha256-KyUfrKHnRO3lMin0seSNFRnRRTPo12NbbvbkSpxSMQE=";
     };
-    "32" = latestVersionForNc."31";
+    "33" = {
+      version = "8.0.1";
+      appHash = "sha256-B+O78qjBQbmMnFAvH/5a+YBive+rkBG9AKTX7G3qNR0=";
+      srcHash = "sha256-t/DiGJzSey9YpV5GkepKSGjr5gXc9KWDBtSY5UPRlEU=";
+    };
   };
   currentVersionInfo =
     latestVersionForNc.${ncVersion}
```

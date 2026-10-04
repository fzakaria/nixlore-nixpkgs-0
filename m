From: "djmaze" <djmaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwhispr: init at 1.10.3
Date: Sun, 04 Oct 2026 15:02:11 +0000
Message-ID: <520102.c5981350888@nixpkgs.nixlore.dev>
In-Reply-To: <520102@nixpkgs.nixlore.dev>
References: <520102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520102#issuecomment-5981350888
X-GitHub-Login: djmaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can be updated to the 1.10.2 in the meantime:

```diff
diff --git a/pkgs/by-name/op/openwhispr/package.nix b/pkgs/by-name/op/openwhispr/package.nix                                                                     index b95f5bbd8ad1..c49a2bddad55 100644
--- a/pkgs/by-name/op/openwhispr/package.nix
+++ b/pkgs/by-name/op/openwhispr/package.nix
@@ -7,11 +7,11 @@

 let
   pname = "openwhispr";
-  version = "1.8.1";
+  version = "1.10.2";

   src = fetchurl {
     url = "https://github.com/OpenWhispr/openwhispr/releases/download/v${version}/OpenWhispr-${version}-linux-x86_64.AppImage";
-    hash = "sha256-9QPEEb20XrbhNNYl45z/TmC2d0/+CzzfkKi0EOzR9uY=";
+    hash = "sha256-DIHGn6K0xcFypMedDzmSqg6xoFG3JRnB3QRQhgvJgd4=";
   };

   appimageContents = appimageTools.extract {
```

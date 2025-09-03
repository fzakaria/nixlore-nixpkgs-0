From: "amerinor01" <amerinor01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartero: 0.2.2 -> 0.2.4
Date: Wed, 03 Sep 2025 15:28:42 +0000
Message-ID: <434071.r3181209124@nixpkgs.nixlore.dev>
In-Reply-To: <434071@nixpkgs.nixlore.dev>
References: <434071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434071#pullrequestreview-3181209124
X-GitHub-Login: amerinor01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi I'm back! :smile: 

Thanks once again for the contribution. I think there are still some duplicated dependencies.
Let me know if you need any help.

Here is the diff where I removed duplicates.
```diff
--- a/pkgs/by-name/ca/cartero/package.nix
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -49,14 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapGAppsHook4
     desktop-file-utils
     libxml2
-    meson
-    ninja
     python313
-    cargo
-    rustc
-    pkg-config
-    blueprint-compiler
-    desktop-file-utils
     gtk4
     shared-mime-info
     glib
```

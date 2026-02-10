From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Tue, 10 Feb 2026 23:26:45 +0000
Message-ID: <487711.rc2790760907@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc2790529954@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc2790529954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r2790760907
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix

Seems like GitHub has problems with this for some reason:

```diff
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index e1442a71d0..2967b53826 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -110,8 +110,7 @@
   ];
   buildInputs = [
     electron.electronWrapHook
-  ]
-  ++ (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);
+  ];
 
   patches = [
     ./force-90-days-expiration.patch
```

From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-browser: fix build against CMake >= 3.5
Date: Mon, 13 Oct 2025 12:06:15 +0000
Message-ID: <449852.rc2426150477@nixpkgs.nixlore.dev>
In-Reply-To: <449852.patch.e082182f013f@nixpkgs.nixlore.dev>
References: <449852@nixpkgs.nixlore.dev> <449852.patch.e082182f013f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449852#discussion_r2426150477
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/browser.nix b/pkgs/applications/networking/sync/rclone/browser.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>      wrapQtAppsHook
>    ];
>  
> +  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

```suggestion
  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.10" ];
```
Please read #445447.

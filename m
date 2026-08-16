From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libusb1 as a dependency to platformio's chroot
Date: Sun, 16 Aug 2026 18:32:32 +0000
Message-ID: <493365.rc3792524144@nixpkgs.nixlore.dev>
In-Reply-To: <493365.patch.8cc89f6ea8eb@nixpkgs.nixlore.dev>
References: <493365@nixpkgs.nixlore.dev> <493365.patch.8cc89f6ea8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493365#discussion_r3792524144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformio-chrootenv/package.nix b/pkgs/by-name/pl/platformio-chrootenv/package.nix
> @@ -44,7 +45,7 @@ buildFHSEnv {
>    meta = {
>      description = "Open source ecosystem for IoT development";
>      homepage = "https://platformio.org";
> -    maintainers = with lib.maintainers; [ mog ];
> +    maintainers = with lib.maintainers; [ mog nikp123 ];

```suggestion
    maintainers = with lib.maintainers; [
      mog
      nikp123
    ];
```
the formatter can be a bit annoying at times

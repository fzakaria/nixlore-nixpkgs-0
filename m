From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: 2025.2.0 -> 2026.5.0
Date: Wed, 15 Apr 2026 19:07:49 +0000
Message-ID: <484560.rc3088776108@nixpkgs.nixlore.dev>
In-Reply-To: <484560.patch.e4c536d0c797@nixpkgs.nixlore.dev>
References: <484560@nixpkgs.nixlore.dev> <484560.patch.e4c536d0c797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484560#discussion_r3088776108
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
> @@ -6,30 +6,41 @@
>    copyDesktopItems,
>    makeDesktopItem,
>    makeWrapper,
> +  xcbuild,
>    libpng,
>    libX11,
>    libXi,
>    libXtst,

```suggestion
  libx11,
  libxi,
  libxtst,
```

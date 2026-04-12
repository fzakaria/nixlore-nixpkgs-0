From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission_4-{mac,qt,qt5}: enable mac gui
Date: Sun, 12 Apr 2026 15:40:53 +0000
Message-ID: <500850.rc3069675696@nixpkgs.nixlore.dev>
In-Reply-To: <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
References: <500850@nixpkgs.nixlore.dev> <500850.patch.2cb9c37ad3a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500850#discussion_r3069675696
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
> @@ -24,14 +24,14 @@
> [...]
>    # Build options
>    enableGTK3 ? false,
>    gtkmm3,
>    libpthread-stubs,
>    wrapGAppsHook3,
>    enableQt5 ? false,
>    enableQt6 ? false,
> +  enableMac ? false,

```suggestion
  enableMacGui ? false,
```

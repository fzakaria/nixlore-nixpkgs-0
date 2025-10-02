From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beyond-all-reason: add desktop item
Date: Thu, 02 Oct 2025 23:21:22 +0000
Message-ID: <448043.rc2400381900@nixpkgs.nixlore.dev>
In-Reply-To: <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
References: <448043@nixpkgs.nixlore.dev> <448043.patch.f26d273cc204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448043#discussion_r2400381900
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beyond-all-reason/package.nix b/pkgs/by-name/be/beyond-all-reason/package.nix
> @@ -12,12 +12,24 @@ let
> [...]
>  
>    extraPkgs = pkgs: [ openal ];
>  
> +  extraInstallCommands = ''
> +    ls -lisah ${appimageContents}
> +    install -m 444 -D ${appimageContents}/beyond-all-reason.desktop $out/share/applications/beyond-all-reason.desktop
> +    install -m 444 -D ${appimageContents}/beyond-all-reason.png \
> +      $out/share/icons/hicolor/0x0/apps/beyond-all-reason.png

```suggestion
      $out/share/icons/hicolor/256x256/apps/beyond-all-reason.png
```

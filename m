From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windows.sdk: 17.14.10+36327.8 -> 17.14.13+36414.22
Date: Fri, 22 Aug 2025 15:34:17 +0000
Message-ID: <434017.rc2294063636@nixpkgs.nixlore.dev>
In-Reply-To: <434017.rc2294053235@nixpkgs.nixlore.dev>
References: <434017@nixpkgs.nixlore.dev> <434017.rc2294053235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434017#discussion_r2294063636
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/update.nu b/pkgs/os-specific/windows/msvcSdk/update.nu
> @@ -1,5 +1,6 @@
>  #!/usr/bin/env nix-shell
>  #!nix-shell -i nu -p nushell xwin
> +#!nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f2edb71fbfb1dae0546873c9798551a71bc3e78b.tar.gz

Oh I forgot to remove that, it was just so I could draft this update before xwin was updated on my system.

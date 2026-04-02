From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Thu, 02 Apr 2026 09:11:40 +0000
Message-ID: <505658.rc3026852170@nixpkgs.nixlore.dev>
In-Reply-To: <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.patch.2506b044feed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3026852170
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zinit/package.nix b/pkgs/by-name/zi/zinit/package.nix
> @@ -20,27 +20,34 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      install -m0755 share/git-process-output.zsh $out/share/zinit
> +    install -m0644 share/rpm2cpio.zsh $out/share/zinit
>  
>      # Autocompletion
>      installShellCompletion --zsh _zinit
>  
>      # Manpage
> -    mkdir -p ${placeholder "man"}/share/man/man{1..9}

Please do not remove this line. See [this](https://github.com/NixOS/nixpkgs/pull/358234#discussion_r1874772231).

https://github.com/zdharma-continuum/zinit/blob/6c9ac1c4bc9bcaede64cb473759ac2c5b9187f98/zinit.zsh#L1331-L1334

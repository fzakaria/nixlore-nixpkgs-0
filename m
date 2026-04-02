From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: refactor to allow darwin builds
Date: Thu, 02 Apr 2026 12:19:39 +0000
Message-ID: <505658.rc3027711484@nixpkgs.nixlore.dev>
In-Reply-To: <505658.rc3026852170@nixpkgs.nixlore.dev>
References: <505658@nixpkgs.nixlore.dev> <505658.rc3026852170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505658#discussion_r3027711484
X-GitHub-Login: kaynetik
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

Feedback applied; thanks for pointing it out.
